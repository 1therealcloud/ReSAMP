// stream track loader
#include "../Core/Camera.h"
#include "../Core/FileMgr.h"
#include "../ModLoader/ModAudio.h"
#include "../RwStuff/MemoryMgr.h"
#include "../Vehicles/handlingMgr.h"
#include "AEDataStream.h"
#include "AETrackLoader.h"

#include "../platform/platform.h"
// getDvdGamePath
#include "../win/osw.h"

#include <stdio.h>
#include <string.h>

// GetFileSize's for a file just opened
static uint32 GetConfigFileSize(FILE* file)
{
    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    fseek(file, 0, SEEK_SET);
    return size < 0 ? 0 : (uint32)size;
}

CAETrackLoader::CAETrackLoader() : m_bInitialised(false), m_pDvdGamePath(NULL) {}

CAETrackLoader::~CAETrackLoader()
{
    if (m_bInitialised)
    {
        CMemoryMgr::Free(m_pTrackLookupTable);
        CMemoryMgr::Free(m_pStreamPackTable);
    }

    if (m_pDvdGamePath)
        delete[] m_pDvdGamePath;
}

bool CAETrackLoader::Initialise()
{
    if (!LoadStreamPackTable())
        return false;

    if (!LoadTrackLookupTable())
        return false;

    m_bStreamsOnDvd = false;

    char* fileName = new char[strlen(m_pStreamPackTable->BaseFilename) + 47];

    strcpy(fileName, "AUDIO\\STREAMS\\");
    strcat(fileName, m_pStreamPackTable->BaseFilename);

    // mod loader: a mod's copy of the pack counts as the game's
    const char* pModPack = CModAudio::GetStreamPackPath(m_pStreamPackTable->BaseFilename);
    s_native hFile = CFileMgr::OpenFile(pModPack ? pModPack : fileName, "r");

    bool bFound = false;

    if (hFile > 0)
    {
        m_bStreamsOnDvd = false;
        CFileMgr::CloseFile(hFile);
        bFound = true;
    }
    else
    {
        m_pDvdGamePath = getDvdGamePath();

        if (m_pDvdGamePath)
        {
            strcpy(fileName, m_pDvdGamePath);
            strcat(fileName, "AUDIO\\STREAMS\\");
            strcat(fileName, m_pStreamPackTable->BaseFilename);

            hFile = CFileMgr::OpenFile(fileName, "r");

            if (hFile > 0)
            {
                m_bStreamsOnDvd = true;
                CFileMgr::CloseFile(hFile);
                bFound = true;
            }
        }
    }

    if (bFound)
    {
        delete[] fileName;

        m_bInitialised = true;

        return true;
    }

    delete[] fileName;

    return false;
}

bool CAETrackLoader::LoadStreamPackTable()
{
    uint32 dwSize;
    FILE* file = PlatFOpen(CModAudio::GetConfigPath("AUDIO\\CONFIG\\STRMPAKS.DAT"), "rb");

    if (!file)
        return false;

    dwSize = GetConfigFileSize(file);

    m_pStreamPackTable = (tStreamPackFile*)CMemoryMgr::Malloc(dwSize, 0);

    dwSize = (uint32)fread(m_pStreamPackTable, 1, dwSize, file);

    fclose(file);

    m_numPacks = dwSize / sizeof(tStreamPackFile);

    return true;
}

bool CAETrackLoader::LoadTrackLookupTable()
{
    FILE* file = PlatFOpen(CModAudio::GetConfigPath("AUDIO\\CONFIG\\TRAKLKUP.DAT"), "rb");

    if (!file)
        return false;

    uint32 dwSize = GetConfigFileSize(file);

    m_pTrackLookupTable = (tTrackLookup*)CMemoryMgr::Malloc(dwSize, 0);

    // a short read has fewer tracks
    size_t numRead = fread(m_pTrackLookupTable, 1, dwSize, file);

    m_numTracks = (unsigned int)(numRead / sizeof(tTrackLookup));

    fclose(file);

    return true;
}

CAEDataStream* CAETrackLoader::GetDataStream(unsigned int TrackID)
{
    char* fileName;

    if (TrackID >= m_numTracks)
        return NULL;

    if (m_pTrackLookupTable[TrackID].PackFile > m_numPacks)
        return NULL;

    unsigned int size;

    if (m_bStreamsOnDvd)
        size = (uint32)(strlen(m_pStreamPackTable[m_pTrackLookupTable[TrackID].PackFile].BaseFilename) + strlen(m_pDvdGamePath) + 21);
    else
        size = (uint32)(strlen(m_pStreamPackTable[m_pTrackLookupTable[TrackID].PackFile].BaseFilename) + 21);

    fileName = new char[size];

    if (m_bStreamsOnDvd)
    {
        strcpy(fileName, m_pDvdGamePath);
        strcat(fileName, "AUDIO\\STREAMS\\");
    }
    else
        strcpy(fileName, "AUDIO\\STREAMS\\");

    strcat(fileName, m_pStreamPackTable[m_pTrackLookupTable[TrackID].PackFile].BaseFilename);

    // mod loader: the pack from a mod that has it
    if (const char* pModPack = CModAudio::GetStreamPackPath(m_pStreamPackTable[m_pTrackLookupTable[TrackID].PackFile].BaseFilename))
    {
        delete[] fileName;
        fileName = new char[strlen(pModPack) + 1];
        strcpy(fileName, pModPack);
    }

    CAEDataStream* stream = new CAEDataStream(TrackID, fileName, m_pTrackLookupTable[TrackID].FileOffset + sizeof(tTrackHeader), m_pTrackLookupTable[TrackID].NumBytes, true);

    CFileMgr::SetDir("");

    if (!stream->Initialise())
    {
        if (stream)
            delete stream;

        stream = NULL;
    }

    return stream;
}

