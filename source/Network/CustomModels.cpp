#include "CustomModels.h"

#include "../Core/FileMgr.h"
#include "../Core/KeyGen.h"
#include "../Core/Platform/platform.h"
#include "../Core/Threading/Thread.h"
#include "../GUI/ClientConfig.h"
#include "../GUI/Gui.h"
#include "../GUI/Windows/ChatWindow.h"
#include "../GUI/Windows/DownloadWindow.h"
#include "../ModLoader/ModStreaming.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/ModelUtil.h"
#include "../Peds/Ped.h"
#include "../Peds/PedAttachments.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/PlayerSlots.h"
#include "../Renderer/RwStuff/TxdStore.h"
#include "../World/Objects/Object.h"
#include "../World/Pickups.h"
#include "../World/Pools.h"
#include "../World/Streaming/Streaming.h"
#include "CustomModelFiles.h"
#include "LocalPlayer.h"
#include "NetGame.h"
#include "Pools/ObjectPool.h"
#include "Pools/PickupPool.h"
#include "Pools/PlayerPool.h"
#include "Pools/TextDrawPool.h"
#include "Transport/NetSend.h"

#ifdef PLATFORM_WINDOWS
// curl.h skips winsock2 under the project's _WINSOCKAPI_ (which keeps windows.h off winsock.h)
#include <winsock2.h>
#include <ws2tcpip.h>
#endif
#include <curl/curl.h>

#include <algorithm>
#include <atomic>
#include <condition_variable>
#include <deque>
#include <map>
#include <memory>
#include <mutex>
#include <random>
#include <set>
#include <stdio.h>
#include <string.h>
#include <string>
#include <thread>
#include <tuple>
#include <vector>

// at once, as sa-mp
#define NUM_WORKERS 6
// files asked for and not answered yet. sa-mp has one, and a list of 1700 models takes a round trip for each then
#define MAX_UNANSWERED 8
// 200 a second and no more: a server throws out who sends it 500 messages in one, whatever they are, and one close by has
// answered all it was asked by the next frame
#define ASK_INTERVAL_MS 5
#define ASK_BURST_MS 40
// open.mp says nothing about a file it doesn't know, sa-mp waited for good. The time is from the last answer to any; after
// a silence the next ones get less, and after MAX_SILENCES in a row nothing more is asked
#define ANSWER_TIMEOUT_MS 15000
#define SILENT_TIMEOUT_MS 3000
#define MAX_SILENCES 3
// downloads in a row that got nothing out of the file server (no connection, or stuck), all that run at once: the rest
// isn't tried either, each would take as long to fail
#define MAX_DEAD_DOWNLOADS NUM_WORKERS
#define FINISH_TIMEOUT_MS 10000
#define CONNECT_TIMEOUT_S 15L
// slower than this for so long is stuck
#define SLOW_BYTES_PER_S 64L
#define SLOW_TIME_S 30L
#define ABORT_POLL_MS 100
#define MAX_FILE_SIZE (128u * 1024 * 1024)
// open.mp's file server only answers this one
#define USER_AGENT "SAMP/0.3"
// a server can't have more ids than this
#define MAX_MODELS 40000
// the ped stands where it is for this long after its world's models came, as sa-mp's
#define RELEASE_DELAY_MS 1000

// ---- files: the workers' part ----

enum eFileKind
{
    FILE_OBJECT_DFF,
    FILE_SKIN_DFF,
    FILE_TXD,
};

struct CustomFileJob
{
    eFileKind kind;
    uint32 dwCrc;
    uint32 dwSize;
    std::string path;
    std::string url; // none: look in the cache
    std::atomic<uint32> dwReceived{0};
    std::atomic<bool> bAborted{false};
    // the result, set before bDone
    bool bOk = false;
    bool bMissing = false; // not in the cache, not an error
    bool bDead = false;    // the file server didn't work
    std::string error;
    std::atomic<bool> bDone{false};
};
typedef std::shared_ptr<CustomFileJob> CustomFileJobPtr;

static std::vector<std::thread> s_workers;
static std::mutex s_jobMutex;
static std::condition_variable s_jobEvent;
static std::deque<CustomFileJobPtr> s_jobs;
static std::atomic<bool> s_bStopWorkers;

static uint32 Crc32(const std::vector<uint8>& data)
{
    // the game's key is the usual crc without its last step
    return ~CKeyGen::GetKey((const char*)data.data(), (int32)data.size());
}

static bool CheckFile(CustomFileJob& job, const std::vector<uint8>& data)
{
    if (data.size() != job.dwSize)
        job.error = "wrong size";
    else if (Crc32(data) != job.dwCrc)
        job.error = "wrong checksum";
    else if (job.kind == FILE_TXD ? CheckCustomTxd(data.data(), data.size(), job.error) : CheckCustomDff(data.data(), data.size(), job.kind == FILE_SKIN_DFF, job.error))
        return true;
    return false;
}

struct CustomDownload
{
    CustomFileJob* pJob;
    std::vector<uint8> data;
};

static size_t OnDownloadWrite(char* pData, size_t size, size_t count, void* pUser)
{
    CustomDownload* pDownload = (CustomDownload*)pUser;
    size_t bytes = size * count;
    // more than the server said ends it
    if (bytes > pDownload->pJob->dwSize - pDownload->data.size())
        return 0;
    pDownload->data.insert(pDownload->data.end(), pData, pData + bytes);
    pDownload->pJob->dwReceived = (uint32)pDownload->data.size();
    return bytes;
}

// curl_easy_perform doesn't stop while it connects or looks a name up, which takes as long as its timeout: the player would
// wait for that when he quits
static CURLcode Transfer(CURL* pCurl, const CustomFileJob& job)
{
    CURLM* pMulti = curl_multi_init();
    if (!pMulti)
        return CURLE_OUT_OF_MEMORY;
#if LIBCURL_VERSION_NUM >= 0x081400
    // the cleanup doesn't wait for a resolver thread stuck in getaddrinfo
    curl_multi_setopt(pMulti, CURLMOPT_QUICK_EXIT, 1L);
#endif
    CURLcode result = CURLE_ABORTED_BY_CALLBACK;
    int iRunning = 1;
    curl_multi_add_handle(pMulti, pCurl);
    while (curl_multi_perform(pMulti, &iRunning) == CURLM_OK && iRunning && !s_bStopWorkers && !job.bAborted)
        curl_multi_poll(pMulti, nullptr, 0, ABORT_POLL_MS, nullptr);
    int iLeft;
    while (CURLMsg* pMessage = curl_multi_info_read(pMulti, &iLeft))
        if (pMessage->msg == CURLMSG_DONE)
            result = pMessage->data.result;
    curl_multi_remove_handle(pMulti, pCurl);
    curl_multi_cleanup(pMulti);
    return result;
}

// the file in the cache is the one the server means. false: there's none, or it's broken
static bool ReadWholeFile(const CustomFileJob& job, std::vector<uint8>& data)
{
    FILE* file = GameFOpen(job.path.c_str(), "rb");
    if (!file)
        return false;
    // one byte more than there should be, to see a longer file
    data.resize((size_t)job.dwSize + 1);
    data.resize(fread(data.data(), 1, data.size(), file));
    fclose(file);
    return data.size() == job.dwSize && Crc32(data) == job.dwCrc;
}

static bool ReadCachedFile(CustomFileJob& job)
{
    std::vector<uint8> data;
    // a broken one is taken again; a whole one the checks turned down would only come back the same
    if (!ReadWholeFile(job, data))
    {
        job.bMissing = true;
        return false;
    }
    return CheckFile(job, data);
}

// next to its place first, so a file there is always whole
static bool WriteCachedFile(const CustomFileJob& job, const std::vector<uint8>& data)
{
    // another client on the same server writes the same files, and clears away the names it doesn't know
    static const uint32 s_dwProcess = std::random_device()();
    static std::atomic<uint32> s_number;
    char szTemp[MAX_RESOLVED_PATH], szPath[MAX_RESOLVED_PATH], szEnding[48];
    for (int i = 0; i < 2; i++)
    {
        snprintf(szEnding, sizeof(szEnding), ".%u.%u.temp", s_dwProcess, s_number++);
        std::string temp = job.path + szEnding;
        FILE* file = GameFOpen(temp.c_str(), "wb");
        if (!file)
            return false;
        bool bWritten = fwrite(data.data(), 1, data.size(), file) == data.size();
        bWritten = fclose(file) == 0 && bWritten;
        const char* szFrom = ResolveGamePath(temp.c_str(), szTemp, sizeof(szTemp));
        const char* szTo = ResolveGamePath(job.path.c_str(), szPath, sizeof(szPath));
        if (bWritten)
        {
#ifdef PLATFORM_WINDOWS
            // its rename doesn't replace
            remove(szTo);
#endif
            if (rename(szFrom, szTo) == 0)
                return true;
        }
        remove(szFrom);
        std::vector<uint8> there;
        if (ReadWholeFile(job, there))
            return true;
    }
    return false;
}

static bool Download(CustomFileJob& job)
{
    CURL* pCurl = curl_easy_init();
    if (!pCurl)
    {
        job.error = "no download";
        return false;
    }
    CustomDownload download;
    download.pJob = &job;
    curl_easy_setopt(pCurl, CURLOPT_URL, job.url.c_str());
#if LIBCURL_VERSION_NUM >= 0x075500
    curl_easy_setopt(pCurl, CURLOPT_PROTOCOLS_STR, "http,https");
#else
    curl_easy_setopt(pCurl, CURLOPT_PROTOCOLS, (long)(CURLPROTO_HTTP | CURLPROTO_HTTPS));
#endif
    curl_easy_setopt(pCurl, CURLOPT_FOLLOWLOCATION, 0L);
    curl_easy_setopt(pCurl, CURLOPT_USERAGENT, USER_AGENT);
    curl_easy_setopt(pCurl, CURLOPT_CONNECTTIMEOUT, CONNECT_TIMEOUT_S);
    curl_easy_setopt(pCurl, CURLOPT_LOW_SPEED_LIMIT, SLOW_BYTES_PER_S);
    curl_easy_setopt(pCurl, CURLOPT_LOW_SPEED_TIME, SLOW_TIME_S);
    curl_easy_setopt(pCurl, CURLOPT_NOSIGNAL, 1L);
    curl_easy_setopt(pCurl, CURLOPT_FAILONERROR, 1L);
    curl_easy_setopt(pCurl, CURLOPT_SSL_OPTIONS, (long)CURLSSLOPT_REVOKE_BEST_EFFORT);
    curl_easy_setopt(pCurl, CURLOPT_WRITEFUNCTION, OnDownloadWrite);
    curl_easy_setopt(pCurl, CURLOPT_WRITEDATA, &download);
    CURLcode result = Transfer(pCurl, job);
    long status = 0;
    curl_easy_getinfo(pCurl, CURLINFO_RESPONSE_CODE, &status);
    curl_easy_cleanup(pCurl);

    if (result != CURLE_OK)
    {
        job.bDead = result != CURLE_HTTP_RETURNED_ERROR && result != CURLE_WRITE_ERROR;
        job.error = result == CURLE_HTTP_RETURNED_ERROR ? "http " + std::to_string(status) : result == CURLE_WRITE_ERROR ? "bigger than announced" : curl_easy_strerror(result);
        return false;
    }
    if (!CheckFile(job, download.data))
        return false;
    if (!WriteCachedFile(job, download.data))
    {
        job.error = "can't write to the cache";
        return false;
    }
    return true;
}

static void Worker()
{
    for (;;)
    {
        CustomFileJobPtr job;
        {
            std::unique_lock<std::mutex> lock(s_jobMutex);
            s_jobEvent.wait(lock, [] { return s_bStopWorkers || !s_jobs.empty(); });
            if (s_bStopWorkers)
                return;
            job = s_jobs.front();
            s_jobs.pop_front();
        }
        if (!job->bAborted)
        {
            // a file too big for what memory is left fails, not the game
            try
            {
                job->bOk = job->url.empty() ? ReadCachedFile(*job) : Download(*job);
            }
            catch (const std::exception&)
            {
                job->error = "out of memory";
            }
        }
        job->bDone = true;
    }
}

static void StartJob(const CustomFileJobPtr& job)
{
    if (s_workers.empty())
    {
        // counted by curl, the audio streams have theirs. Never given back: a resolver may still run
        curl_global_init(CURL_GLOBAL_DEFAULT);
        s_bStopWorkers = false;
        for (int i = 0; i < NUM_WORKERS; i++)
            s_workers.push_back(CThread::Start("CustomModels", THREADPRIORITY_LOW, Worker));
    }
    {
        std::lock_guard<std::mutex> lock(s_jobMutex);
        s_jobs.push_back(job);
    }
    s_jobEvent.notify_one();
}

// ---- the list ----

enum eFileState
{
    FILE_NEW,      // not looked for yet
    FILE_IN_CACHE, // a worker looks for it in the cache
    FILE_WANTED,   // it isn't there, the server hasn't been asked
    FILE_ASKED,    // rpc 181/182 sent
    FILE_LOADING,  // a worker downloads it
    FILE_READY,
    FILE_FAILED,
};

struct CustomFile
{
    eFileKind kind;
    uint32 dwCrc;
    uint32 dwSize;
    int32 iModel; // the first one with it, for the window
    eFileState state = FILE_NEW;
    uint32 dwAskedAt = 0;
    uint32 dwRequest = 0; // the requests' order, many go out in the same frame
    CustomFileJobPtr job;
};

struct CustomModel
{
    NET_MODEL_INFO info;
    int32 iLocal = -1;
    bool bFailed = false;
};

enum ePhase
{
    PHASE_NONE,    // no list, or done with it
    PHASE_FILES,   // files are asked for
    PHASE_WAITING, // told the server all are there (rpc 184), it hasn't answered (185)
};

static bool s_bDl;
static std::string s_cacheFolder; // with a separator at the end
static std::map<int32, CustomModel> s_models; // by the server's id
static std::map<std::pair<int32, uint32>, CustomFile> s_files; // by kind and crc
static uint32 s_dwCount;
static uint32 s_dwLastModelAt;
static uint32 s_dwWorld;
static ePhase s_phase;
static uint32 s_dwWaitingSince;
static bool s_bToldServer;
static bool s_bPurged;
static int32 s_numFailed;
static uint32 s_dwLastAnswerAt;
static uint32 s_dwNextAskAt; // ProcessFile
static uint32 s_dwRequests;
static int32 s_numSilences;
static int32 s_numDeadDownloads;
static bool s_bFrozen;
static uint32 s_dwReleaseAt;

// made models, for as long as there's room: what makes one, and its local id
typedef std::tuple<uint8, int32, uint32, uint32, uint32, uint32, uint8, uint8> CustomModelKey;
static std::multimap<CustomModelKey, int32> s_localByKey; // the server can have the same one under several ids
static std::vector<int32> s_serverIds; // by local id past the stock ones; 0 when no server has it now
static std::vector<int32> s_freeIds;   // local ids FreeModels took back
static bool s_bNothingToFree;          // FreeModels has been through them for this list
static std::map<std::pair<uint32, uint32>, int32> s_txdSlots; // by crc and size
static bool s_bMade; // models came since the last RefreshStandIns
// loaded for something that's being made, which holds on to its model itself then
static std::vector<int32> s_loaded;

static bool IsWanted(const CustomModel& model)
{
    return model.info.byteType == CUSTOM_MODEL_SKIN || model.info.iWorld == -1 || (uint32)model.info.iWorld == s_dwWorld;
}

static CustomFile& GetFile(const CustomModel& model, uint8 byteType)
{
    eFileKind kind = byteType == CUSTOM_MODEL_FILE_TXD ? FILE_TXD : model.info.byteType == CUSTOM_MODEL_SKIN ? FILE_SKIN_DFF : FILE_OBJECT_DFF;
    uint32 dwCrc = kind == FILE_TXD ? model.info.dwTxd : model.info.dwDff;
    auto it = s_files.find({kind, dwCrc});
    if (it != s_files.end())
        return it->second;
    CustomFile& file = s_files[{kind, dwCrc}];
    file.kind = kind;
    file.dwCrc = dwCrc;
    file.dwSize = kind == FILE_TXD ? model.info.dwTxdSize : model.info.dwDffSize;
    file.iModel = model.info.iModel;
    return file;
}

static std::string GetFilePath(const CustomFile& file)
{
    char szName[32];
    // sa-mp has one name for both kinds of dff, but each kind is checked for what it's used as, and a server can make two
    // files with the same crc
    static const char* const s_aEndings[] = {"dff", "skin.dff", "txd"};
    snprintf(szName, sizeof(szName), "0x%X.%s", file.dwCrc, s_aEndings[file.kind]);
    return s_cacheFolder + szName;
}

static void ShowFile(const CustomFile& file, uint8 byteStatus, uint32 dwReceived)
{
    if (pDownloadWindow)
        pDownloadWindow->UpdateRecord(file.kind == FILE_TXD ? CUSTOM_MODEL_FILE_TXD : CUSTOM_MODEL_FILE_DFF, file.dwCrc, byteStatus, dwReceived, file.dwSize);
}

// error by value: it can be the job's, which goes
static void FailFile(CustomFile& file, std::string error)
{
    file.state = FILE_FAILED;
    file.job = nullptr;
    s_numFailed++;
    CFileMgr::LogError("custom model %d: %s 0x%X: %s", file.iModel, file.kind == FILE_TXD ? "txd" : "dff", file.dwCrc, error.c_str());
    ShowFile(file, DOWNLOAD_FAILED, 0);
}

static void LoadFile(CustomFile& file, const char* szUrl)
{
    file.job = std::make_shared<CustomFileJob>();
    file.job->kind = file.kind;
    file.job->dwCrc = file.dwCrc;
    file.job->dwSize = file.dwSize;
    file.job->path = GetFilePath(file);
    file.job->url = szUrl;
    StartJob(file.job);
}

// one step for a file, dwNow in ms
static void ProcessFile(CustomFile& file, uint32 dwNow, int& iUnanswered, bool& bSilent)
{
    switch (file.state)
    {
        case FILE_NEW:
            if (file.dwSize == 0 || file.dwSize > MAX_FILE_SIZE)
            {
                FailFile(file, "impossible size");
                break;
            }
            file.state = FILE_IN_CACHE;
            LoadFile(file, "");
            break;
        case FILE_IN_CACHE:
            if (!file.job->bDone)
                break;
            if (file.job->bOk)
                file.state = FILE_READY;
            else if (file.job->bMissing)
                file.state = FILE_WANTED;
            else
                FailFile(file, file.job->error);
            file.job = nullptr;
            break;
        case FILE_WANTED:
        {
            if (s_numSilences >= MAX_SILENCES || s_numDeadDownloads >= MAX_DEAD_DOWNLOADS)
            {
                FailFile(file, s_numSilences >= MAX_SILENCES ? "the server doesn't answer" : "the file server doesn't work");
                break;
            }
            if (iUnanswered >= MAX_UNANSWERED || (int32)(dwNow - s_dwNextAskAt) < 0)
                break;
            if (dwNow - s_dwNextAskAt > ASK_BURST_MS)
                s_dwNextAskAt = dwNow - ASK_BURST_MS;
            s_dwNextAskAt += ASK_INTERVAL_MS;
            CNetSend::RequestModelFile(file.kind == FILE_TXD, file.dwCrc);
            file.state = FILE_ASKED;
            file.dwAskedAt = dwNow;
            file.dwRequest = ++s_dwRequests;
            iUnanswered++;
            break;
        }
        case FILE_ASKED:
        {
            uint32 dwSince = (int32)(s_dwLastAnswerAt - file.dwAskedAt) > 0 ? s_dwLastAnswerAt : file.dwAskedAt;
            if (dwNow - dwSince > (s_numSilences ? SILENT_TIMEOUT_MS : ANSWER_TIMEOUT_MS))
            {
                bSilent = true;
                FailFile(file, "the server didn't answer");
            }
            else
                iUnanswered++;
            break;
        }
        case FILE_LOADING:
            if (!file.job->bDone)
            {
                if (s_numDeadDownloads >= MAX_DEAD_DOWNLOADS)
                {
                    file.job->bAborted = true;
                    FailFile(file, "the file server doesn't work");
                }
                else
                    ShowFile(file, DOWNLOAD_RUNNING, file.job->dwReceived);
                break;
            }
            s_numDeadDownloads = file.job->bDead ? s_numDeadDownloads + 1 : 0;
            if (file.job->bOk)
            {
                file.state = FILE_READY;
                file.job = nullptr;
                ShowFile(file, DOWNLOAD_DONE, file.dwSize);
            }
            else
                FailFile(file, file.job->error);
            break;
        default:
            break;
    }
}

static CustomModelKey GetKey(const NET_MODEL_INFO& info)
{
    return CustomModelKey(info.byteType, info.iBase, info.dwDff, info.dwDffSize, info.dwTxd, info.dwTxdSize, info.byteTimeOn, info.byteTimeOff);
}

// one made before, for this server or another. -1 without
static int32 FindMadeModel(const NET_MODEL_INFO& info)
{
    auto range = s_localByKey.equal_range(GetKey(info));
    for (auto it = range.first; it != range.second; ++it)
    {
        int32 iServerId = s_serverIds[it->second - NUM_STOCK_MODEL_INFOS];
        if (iServerId == 0 || iServerId == info.iModel)
            return it->second;
    }
    return -1;
}

static bool HasRoom()
{
    return (!s_freeIds.empty() || (int32)s_serverIds.size() < NUM_CUSTOM_MODEL_INFOS) && CTxdStore::HasFreeSlot();
}

// takes the places back that no model of the list has and nothing uses
static void FreeModels()
{
    // once for a list: looking again for each model that has no room would take long
    if (s_bNothingToFree)
        return;
    s_bNothingToFree = true;

    // what a plugin or a script made stays when the server goes, and can be without its mesh, which holds the reference
    std::set<int32> used, usedSlots;
    for (int32 i = 0; i < CPools::GetPedPool().GetSize(); i++)
        if (CPed* pPed = CPools::GetPedPool().GetSlot(i))
            used.insert(pPed->GetModelIndex());
    for (int32 i = 0; i < CPools::GetObjectPool().GetSize(); i++)
        if (CObject* pObject = CPools::GetObjectPool().GetSlot(i))
            used.insert(pObject->GetModelIndex());
    for (const CPickup& pickup : CPickups::aPickUps)
        used.insert(pickup.MI);

    for (auto it = s_localByKey.begin(); it != s_localByKey.end();)
    {
        int32 iLocal = it->second;
        if (s_serverIds[iLocal - NUM_STOCK_MODEL_INFOS] != 0 || used.count(iLocal) || CModelInfo::GetModelInfo(iLocal)->GetNumRefs() != 0)
        {
            usedSlots.insert(CModelInfo::GetModelInfo(iLocal)->GetTexDictionary());
            ++it;
            continue;
        }
        CStreaming::RemoveModel(iLocal);
        CModStreaming::DropServerFile(iLocal);
        CModelInfo::RemoveModelCopy(iLocal);
        s_freeIds.push_back(iLocal);
        it = s_localByKey.erase(it);
    }
    for (auto it = s_txdSlots.begin(); it != s_txdSlots.end();)
    {
        if (usedSlots.count(it->second) || CTxdStore::GetNumRefs(it->second) != 0)
        {
            ++it;
            continue;
        }
        CStreaming::RemoveModel(it->second + RESOURCE_ID_TXD);
        CModStreaming::DropServerFile(it->second + RESOURCE_ID_TXD);
        CTxdStore::RemoveTxdSlot(it->second);
        it = s_txdSlots.erase(it);
    }
}

// a new one: a local id, a texture slot and a copy of the base. -1 if that isn't possible
static int32 MakeModel(const NET_MODEL_INFO& info)
{
    bool bSkin = info.byteType == CUSTOM_MODEL_SKIN;
    // AddModelCopy takes no other kinds, and nothing may be taken for them
    CBaseModelInfo* pBase = CModelInfo::GetModelInfo(info.iBase);
    if (!pBase || (bSkin ? !IsValidPedModel(info.iBase) : !pBase->AsAtomicModelInfoPtr()))
    {
        CFileMgr::LogError("custom model %d: its base %d is no %s", info.iModel, info.iBase, bSkin ? "skin" : "object");
        return -1;
    }
    if (!HasRoom())
        FreeModels();
    if (!HasRoom())
    {
        CFileMgr::LogError("custom models: all %d places for them are taken", NUM_CUSTOM_MODEL_INFOS);
        return -1;
    }

    auto slot = s_txdSlots.find({info.dwTxd, info.dwTxdSize});
    if (slot == s_txdSlots.end())
    {
        // sa-mp's name for it
        char szSlot[16];
        snprintf(szSlot, sizeof(szSlot), "%X", info.dwTxd);
        slot = s_txdSlots.insert({{info.dwTxd, info.dwTxdSize}, CTxdStore::AddTxdSlot(szSlot)}).first;
    }

    int32 iLocal = s_freeIds.empty() ? NUM_STOCK_MODEL_INFOS + (int32)s_serverIds.size() : s_freeIds.back();
    char szName[16];
    snprintf(szName, sizeof(szName), "mdl%d", info.iModel);
    if (!CModelInfo::AddModelCopy(iLocal, info.iBase, szName, slot->second, info.byteTimeOn, info.byteTimeOff))
    {
        CFileMgr::LogError("custom model %d: its base %d can't be copied", info.iModel, info.iBase);
        return -1;
    }
    if (s_freeIds.empty())
        s_serverIds.push_back(0);
    else
        s_freeIds.pop_back();
    s_localByKey.emplace(GetKey(info), iLocal);
    return iLocal;
}

// a model of the list whose files are here: its place in the engine, which reads the files from this server's folder
static bool TakeModel(CustomModel& model)
{
    int32 iLocal = FindMadeModel(model.info);
    if (iLocal == -1)
        iLocal = MakeModel(model.info);
    if (iLocal == -1)
        return false;
    const CustomFile& dff = GetFile(model, CUSTOM_MODEL_FILE_DFF);
    const CustomFile& txd = GetFile(model, CUSTOM_MODEL_FILE_TXD);
    int32 iSlot = CModelInfo::GetModelInfo(iLocal)->GetTexDictionary();
    if (!CModStreaming::AddServerFile(iSlot + RESOURCE_ID_TXD, GetFilePath(txd).c_str(), txd.dwSize) || !CModStreaming::AddServerFile(iLocal, GetFilePath(dff).c_str(), dff.dwSize))
        return false;
    s_serverIds[iLocal - NUM_STOCK_MODEL_INFOS] = model.info.iModel;
    model.iLocal = iLocal;
    s_bMade = true;
    return true;
}

// they were loaded as a mission's, which the streaming never lets go: a server can have more than there's memory for
static void ReleaseLoaded()
{
    for (int32 iLocal : s_loaded)
        CStreaming::SetMissionDoesntRequireModel(iLocal);
    s_loaded.clear();
}

static bool LoadCustomModel(int32 iLocal)
{
    if (iLocal == -1 || !LoadModel(iLocal))
        return false;
    s_loaded.push_back(iLocal);
    return true;
}

// the cache folder only keeps what the server's list has, as sa-mp's
static void PurgeCache()
{
    std::set<std::string> keep;
    for (auto& entry : s_models)
    {
        for (uint8 byteType : {CUSTOM_MODEL_FILE_DFF, CUSTOM_MODEL_FILE_TXD})
        {
            std::string path = GetFilePath(GetFile(entry.second, byteType));
            keep.insert(path.substr(s_cacheFolder.size()));
        }
    }

    Directory* pDirectory = OpenDirectory(s_cacheFolder.substr(0, s_cacheFolder.size() - 1).c_str());
    if (!pDirectory)
        return;
    std::vector<std::string> gone;
    DirectoryEntry entry;
    while (ReadDirectory(pDirectory, &entry))
    {
        // only what's surely ours: 0x<crc>.dff, .skin.dff, .txd, and those with .<number>.temp behind
        unsigned dwCrc;
        int iLength = 0;
        if (entry.isDirectory || sscanf(entry.name, "0x%8X.%n", &dwCrc, &iLength) != 1 || iLength == 0)
            continue;
        std::string ext = entry.name + iLength;
        bool bWhole = ext == "dff" || ext == "skin.dff" || ext == "txd";
        bool bTemp = (ext.compare(0, 4, "dff.") == 0 || ext.compare(0, 9, "skin.dff.") == 0 || ext.compare(0, 4, "txd.") == 0) && ext.size() > 9 &&
                     ext.compare(ext.size() - 5, 5, ".temp") == 0;
        if (bTemp || (bWhole && !keep.count(entry.name)))
            gone.push_back(entry.name);
    }
    CloseDirectory(pDirectory);
    for (const std::string& name : gone)
    {
        char szPath[MAX_RESOLVED_PATH];
        remove(ResolveGamePath((s_cacheFolder + name).c_str(), szPath, sizeof(szPath)));
    }
}

// what was made before its model came shows the question mark
static void RefreshStandIns()
{
    if (!s_bMade)
        return;
    s_bMade = false;
    if (CNetObjectPool* pObjects = pNetGame->GetObjectPool())
        for (int i = 0; i < MAX_OBJECTS; i++)
            pObjects->RefreshModel((uint16)i);
    if (CPickupPool* pPickups = pNetGame->GetPickupPool())
        pPickups->RefreshModels();
    if (CTextDrawPool* pTextDraws = pNetGame->GetTextDrawPool())
        pTextDraws->RefreshCustomModels();
    RefreshAttachedObjects();
}

// the ped stays where it is, there may be nothing to stand on yet
static void FreezePed(bool bFreeze)
{
    if (bFreeze == s_bFrozen)
        return;
    HoldLocalPlayerForModels(bFreeze);
    s_bFrozen = bFreeze;
}

static void SendComplete()
{
    CNetSend::RequestsComplete();
    s_bToldServer = true;
}

void CCustomModels::Reset(bool bJoinedAsDl, const char* szHost, int iPort)
{
    s_dwNextAskAt = TickCount();
    for (auto& entry : s_files)
        if (entry.second.job)
            entry.second.job->bAborted = true;
    s_files.clear();
    s_models.clear();
    std::fill(s_serverIds.begin(), s_serverIds.end(), 0);
    ReleaseLoaded();
    s_bNothingToFree = false;
    s_bDl = bJoinedAsDl;
    s_dwCount = 0;
    s_dwWorld = 0;
    s_phase = PHASE_NONE;
    s_bToldServer = false;
    s_bPurged = false;
    s_numFailed = 0;
    s_numSilences = 0;
    s_numDeadDownloads = 0;
    FreezePed(false);
    if (pDownloadWindow)
        pDownloadWindow->Hide();
    if (!bJoinedAsDl)
        return;

    // <user files>/SAMP/cache/<host>.<port>, sa-mp's own: the name can't lead out of it
    std::string host;
    for (const char* p = szHost; *p && host.size() < 25; p++)
        if ((*p >= '0' && *p <= '9') || (*p >= 'a' && *p <= 'z') || (*p >= 'A' && *p <= 'Z') || *p == '.')
            host += *p;
    s_cacheFolder = std::string(ClientGetDataDirectory()) + "\\cache\\" + host + "." + std::to_string(iPort);
    MakeDirectory(s_cacheFolder.c_str());
    s_cacheFolder += "\\";
}

void CCustomModels::Restart()
{
    s_phase = PHASE_NONE;
    s_bToldServer = false;
    s_numSilences = 0;
    s_numDeadDownloads = 0;
    // another try for what failed, and what was asked for may never be answered now
    for (auto it = s_files.begin(); it != s_files.end();)
        it = it->second.state == FILE_FAILED || it->second.state == FILE_ASKED ? s_files.erase(it) : std::next(it);
    for (auto& entry : s_models)
        entry.second.bFailed = false;
    FreezePed(false);
    if (pDownloadWindow)
        pDownloadWindow->Hide();
}

void CCustomModels::AddModel(const NET_MODEL_INFO& info)
{
    bool bSkin = info.byteType == CUSTOM_MODEL_SKIN;
    if (!s_bDl || (!bSkin && info.byteType != CUSTOM_MODEL_OBJECT) || !IsCustomId(info.iModel) || bSkin != (info.iModel > 0) || info.iBase < 0 ||
        info.iBase >= NUM_STOCK_MODEL_INFOS || (s_models.size() >= MAX_MODELS && !s_models.count(info.iModel)))
        return;

    // by the server's id: open.mp gives a model added later the last one's index
    CustomModel& model = s_models[info.iModel];
    if (model.iLocal != -1 && memcmp(&model.info.byteType, &info.byteType, sizeof(info) - offsetof(NET_MODEL_INFO, byteType)) != 0)
    {
        // another model under the same id. What still shows the old one keeps it
        s_serverIds[model.iLocal - NUM_STOCK_MODEL_INFOS] = 0;
        model.iLocal = -1;
    }
    model.info = info;
    model.bFailed = false;
    s_dwCount = info.dwCount;
    s_dwLastModelAt = TickCount();
    if (s_phase == PHASE_NONE && !s_bToldServer)
        s_phase = PHASE_FILES;
}

void CCustomModels::SetWorld(uint32 dwWorld)
{
    if (dwWorld == s_dwWorld)
        return;
    s_dwWorld = dwWorld;
    // the server waits for a new "all there", also when nothing's missing
    if (s_bDl && !s_models.empty())
    {
        s_phase = PHASE_FILES;
        s_bToldServer = false;
    }
}

void CCustomModels::SetFileUrl(uint8 byteType, uint32 dwCrc, const char* szUrl)
{
    // the same dff can be asked for twice, for an object and for a skin
    for (eFileKind kind : {FILE_OBJECT_DFF, FILE_SKIN_DFF, FILE_TXD})
    {
        if ((kind == FILE_TXD) != (byteType == CUSTOM_MODEL_FILE_TXD))
            continue;
        auto it = s_files.find({kind, dwCrc});
        if (it == s_files.end() || it->second.state != FILE_ASKED)
            continue;
        s_dwLastAnswerAt = TickCount();
        s_numSilences = 0;
        it->second.state = FILE_LOADING;
        LoadFile(it->second, szUrl);
        ShowFile(it->second, DOWNLOAD_RUNNING, 0);
        return;
    }
}

void CCustomModels::RefuseFile(uint8 byteType, uint32 dwCrc)
{
    // without a name it's the one asked for first, the server answers in order
    CustomFile* pRefused = nullptr;
    for (auto& entry : s_files)
    {
        CustomFile& file = entry.second;
        if (file.state != FILE_ASKED || (byteType != 0 && ((file.kind == FILE_TXD) != (byteType == CUSTOM_MODEL_FILE_TXD) || file.dwCrc != dwCrc)))
            continue;
        if (!pRefused || (int32)(file.dwRequest - pRefused->dwRequest) < 0)
            pRefused = &file;
    }
    if (!pRefused)
        return;
    s_dwLastAnswerAt = TickCount();
    s_numSilences = 0;
    FailFile(*pRefused, "refused by the server");
}

void CCustomModels::Finished()
{
    if (s_phase == PHASE_WAITING)
        s_phase = PHASE_NONE;
}

void CCustomModels::Process()
{
    ReleaseLoaded();
    if (!s_bDl)
        return;
    uint32 dwNow = TickCount();

    if (s_bFrozen && s_phase == PHASE_NONE && (int32)(dwNow - s_dwReleaseAt) >= 0)
        FreezePed(false);

    if (s_phase == PHASE_NONE)
    {
        // a server without models sends no list, but open.mp holds its objects back until it hears this
        if (!s_bToldServer)
            SendComplete();
        return;
    }

    if (s_phase == PHASE_WAITING)
    {
        if (dwNow - s_dwWaitingSince > FINISH_TIMEOUT_MS)
            s_phase = PHASE_NONE;
    }

    if (s_phase == PHASE_FILES)
    {
        // the rest of the list may still be on its way
        if (s_models.size() < s_dwCount && dwNow - s_dwLastModelAt < 3000)
            return;
        if (!s_bPurged)
        {
            PurgeCache();
            s_bPurged = true;
        }

        int iUnanswered = 0;
        bool bSilent = false;
        std::set<CustomFile*> files;
        uint32 dwLeft = 0;
        for (auto& entry : s_models)
        {
            CustomModel& model = entry.second;
            if (model.iLocal != -1 || model.bFailed || !IsWanted(model))
                continue;
            CustomFile* apFiles[2] = {&GetFile(model, CUSTOM_MODEL_FILE_DFF), &GetFile(model, CUSTOM_MODEL_FILE_TXD)};
            for (CustomFile* pFile : apFiles)
                if (files.insert(pFile).second)
                    ProcessFile(*pFile, dwNow, iUnanswered, bSilent);
            if (apFiles[0]->state == FILE_FAILED || apFiles[1]->state == FILE_FAILED)
                model.bFailed = true;
            else if (apFiles[0]->state == FILE_READY && apFiles[1]->state == FILE_READY)
            {
                model.bFailed = !TakeModel(model);
                s_numFailed += model.bFailed;
            }
            else
                dwLeft++;
        }

        if (bSilent)
            s_numSilences++;

        uint32 dwToLoad = 0;
        for (CustomFile* pFile : files)
            dwToLoad += pFile->state >= FILE_WANTED && pFile->state <= FILE_LOADING;
        if (pDownloadWindow && dwToLoad)
        {
            pDownloadWindow->Show(1);
            pDownloadWindow->SetLeft(dwToLoad);
        }
        CLocalPlayer* pLocal = pNetGame->GetPlayerPool()->GetLocalPlayer();
        if (dwLeft && s_dwWorld != 0 && pLocal && pLocal->IsActive())
            FreezePed(true);
        if (dwLeft)
            return;

        SendComplete();
        s_phase = PHASE_WAITING;
        s_dwWaitingSince = dwNow;
        s_dwReleaseAt = dwNow + RELEASE_DELAY_MS;
        if (pDownloadWindow)
            pDownloadWindow->Hide();
        if (s_numFailed && pChatWindow)
            pChatWindow->AddInfoMessage("%d model files couldn't be loaded, see the log.", s_numFailed);
        s_numFailed = 0;
        RefreshStandIns();
    }
}

bool CCustomModels::IsWaiting()
{
    return s_bDl && s_phase != PHASE_NONE;
}

void CCustomModels::Shutdown()
{
    {
        // under the lock: a worker about to wait would miss it and wait for good
        std::lock_guard<std::mutex> lock(s_jobMutex);
        s_bStopWorkers = true;
    }
    s_jobEvent.notify_all();
    for (std::thread& worker : s_workers)
        worker.join();
    s_workers.clear();
    s_jobs.clear();
}

int32 CCustomModels::GetLocalId(int32 iServerId)
{
    if (!IsCustomId(iServerId))
        return -1;
    auto it = s_models.find(iServerId);
    return it != s_models.end() ? it->second.iLocal : -1;
}

bool CCustomModels::IsActive()
{
    return s_bDl;
}

bool CCustomModels::IsListed(int32 iServerId)
{
    return s_models.count(iServerId) != 0;
}

int32 CCustomModels::GetServerId(int32 iModel)
{
    int32 i = iModel - NUM_STOCK_MODEL_INFOS;
    return i >= 0 && i < (int32)s_serverIds.size() && s_serverIds[i] != 0 ? s_serverIds[i] : iModel;
}

int32 CCustomModels::GetObjectModel(int32 iServerId)
{
    if (iServerId >= 0 && iServerId < NUM_STOCK_MODEL_INFOS)
        return CModelInfo::GetModelInfo(iServerId) ? iServerId : MODEL_MISSING_OBJECT;
    int32 iLocal = iServerId < 0 ? GetLocalId(iServerId) : -1;
    return LoadCustomModel(iLocal) ? iLocal : MODEL_MISSING_OBJECT;
}

int32 CCustomModels::GetSkin(int32 iSkin, int32 iCustomSkin)
{
    // open.mp leaves whatever was in memory in an actor's
    int32 iLocal = iCustomSkin > 0 ? GetLocalId(iCustomSkin) : -1;
    return LoadCustomModel(iLocal) ? iLocal : iSkin;
}

int32 CCustomModels::GetTxdSlot(const char* szDictionary)
{
    if (strncmp(szDictionary, "mdl", 3) != 0)
        return -1;
    int32 iLocal = GetLocalId(atoi(szDictionary + 3));
    if (iLocal == -1)
        return -1;
    int32 iSlot = CModelInfo::GetModelInfo(iLocal)->GetTexDictionary();
    if (!CTxdStore::GetTxd(iSlot))
    {
        CStreaming::RequestModel(iSlot + RESOURCE_ID_TXD, STRFLAG_FORCE_LOAD | STRFLAG_PRIORITY_LOAD);
        CStreaming::LoadAllRequestedModels(false);
    }
    return CTxdStore::GetTxd(iSlot) ? iSlot : -1;
}
