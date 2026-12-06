// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "AEAudioEntity.h"
#include "AEBasicDefinitions.h"

class CAESound;
class CEntity;
class CPed;

enum
{
    SPEECH_SLOT_FREE,
    SPEECH_SLOT_LOADING,
    SPEECH_SLOT_WAITING,
    SPEECH_SLOT_REQUESTED,
    SPEECH_SLOT_RESERVED,
    SPEECH_SLOT_PLAYING,
};

class CAEPedSpeechAudioEntity;

// the speech ped types (CAEPedSpeechAudioEntity::m_PedType, indexing aAudioPedTypeNames): from the DWARF, an
// anonymous enum (AEPedSpeechAudioEntity.h:49)
enum
{
    PED_TYPE_GEN,
    PED_TYPE_EMG,
    PED_TYPE_PLAYER,
    PED_TYPE_GANG,
    PED_TYPE_GIRLFRIEND,
    PED_TYPE_SPECIAL,
    PED_TYPE_END,
};

class CAEPedSpeechSlot
{
    int16 m_InUse;
    CAEPedSpeechAudioEntity* m_pAudioEntity;
    CAESound* m_pSound;
    int16 m_SoundID;
    int16 m_BankID;
    uint32 m_StartPlaybackTime;
    int16 m_GlobalSpeechContext;
    int16 m_PedType;
    bool m_bForceAudible;
    bool m_ReservedForPedConversation;

public:
    CAEPedSpeechSlot() {}
    ~CAEPedSpeechSlot() {}
    void Initialise()
    {
        m_InUse = SPEECH_SLOT_FREE;
        m_pAudioEntity = NULL;
        m_pSound = NULL;
        m_SoundID = -1;
        m_BankID = -1;
        m_StartPlaybackTime = 0;
        m_GlobalSpeechContext = -1;
        m_PedType = -1;
        m_ReservedForPedConversation = false;
        m_bForceAudible = false;
    }
    int16 GetInUse()
    {
        return m_InUse;
    }
    void SetInUse(int16 iu)
    {
        m_InUse = iu;
    }
    CAEPedSpeechAudioEntity* GetAudioEntity()
    {
        return m_pAudioEntity;
    }
    void SetAudioEntity(CAEPedSpeechAudioEntity* ae)
    {
        m_pAudioEntity = ae;
    }
    void SetSound(CAESound* s)
    {
        m_pSound = s;
    }
    int16 GetSoundID()
    {
        return m_SoundID;
    }
    void SetSoundID(int16 sid)
    {
        m_SoundID = sid;
    }
    int16 GetBankID()
    {
        return m_BankID;
    }
    void SetBankID(int16 bid)
    {
        m_BankID = bid;
    }
    uint32 GetStartPlaybackTime()
    {
        return m_StartPlaybackTime;
    }
    void SetStartPlaybackTime(uint32 spt)
    {
        m_StartPlaybackTime = spt;
    }
    int16 GetGlobalSpeechContext()
    {
        return m_GlobalSpeechContext;
    }
    void SetGlobalSpeechContext(int16 sc)
    {
        m_GlobalSpeechContext = sc;
    }
    int16 GetPedType()
    {
        return m_PedType;
    }
    void SetPedType(int16 pt)
    {
        m_PedType = pt;
    }
    bool GetForceAudible()
    {
        return m_bForceAudible;
    }
    void SetForceAudible(bool fa)
    {
        m_bForceAudible = fa;
    }
    int16 GetReservedForPedConversation()
    {
        return m_ReservedForPedConversation;
    }
    void SetReservedForPedConversation(bool c)
    {
        m_ReservedForPedConversation = c;
    }
};

// 0x100 bytes: CPed has it at 0x294 and m_PedWeaponAudioEntity at 0x394 (CPed's constructor)
class CAEPedSpeechAudioEntity : public CAEAudioEntity
{
public:
    static int16 s_Conversation[4][2];
    static int16 s_ConversationLength;
    static bool s_bForceAudible;
    CAESound* SoundPtrs[5];
    static int16 s_PhraseMemory[150][2];
    static CAEPedSpeechSlot s_PedSpeechSlots[6];
    static int16 s_NextSpeechSlot;
    static CPed* s_pConversationPed1;
    static CPed* s_pConversationPed2;
    static int16 s_pConversationPedSlot1;
    static int16 s_pConversationPedSlot2;
    static bool s_bPedConversationHappening;
    static bool s_bAllSpeechDisabled;
    static bool s_bAPlayerSpeaking;
    static uint32 s_nCJMoodOverrideTime;
    static int16 s_nCJBasicMood;
    static int16 s_nCJGangBanging;
    static int16 s_nCJFat;
    static int16 s_nCJWellDressed;
    bool b_Initialised;
    int16 m_PedType;
    int16 m_VoiceID;
    int16 m_bFemale;
    bool m_bPlayingSpeech;
    bool m_bSpeechDisabled;
    bool m_bSpeechDisabledForScriptSpeech;
    bool m_bFrontEnd;
    bool m_bForceAudible;
    CAESound* m_pSound;
    int16 m_SoundID;
    int16 m_BankID;
    int16 m_PedSpeechSlotID;
    float m_fEventVolume;
    int16 m_LastUsedGlobalSpeechContext;
    uint32 m_NextTimeCanSayPain[19];
    CAEPedSpeechAudioEntity();
    ~CAEPedSpeechAudioEntity() {}
    void AddAudioEvent(tAudioEvent);
    int16 AddSayEvent(tAudioEvent AudioEvent, int16 GlobalSpeechContext, uint32 StartTimeDelay, float Probability, bool OverideSilence, bool bForceAudible, bool bFrontEnd);
    virtual void AddScriptSayEvent(tAudioEvent AudioEvent, tAudioEvent ScriptID, bool OverideSilence, bool bForceAudible, bool bFrontEnd);
    virtual void UpdateParameters(CAESound* pSound, int16 PlayTime);
    static void StaticInitialise();
    static void Service();
    static void Reset();
    static bool RequestPedConversation(CPed* pPed1, CPed* pPed2);
    static void ReleasePedConversation();
    static bool ReservePedConversationSpeechSlots();
    static void SetUpConversation();
    static int16 GetAudioPedType(char* pString);
    static int16 GetVoice(char* pString, int16 AudioPedType);
    static int16 GetCurrentCJMood();
    static void SetCJMood(int16 nBasicMood, uint32 nTimeInMilliseconds, int16 nGangBanging, int16 nFat, int16 nWellDressed);
    static bool IsCJDressedInForGangSpeech();
    void Initialise(CEntity* pPed);
    virtual void Terminate();
    virtual void PlayLoadedSound();
    bool GetPedTalking();
    void DisablePedSpeech(int16 Curtail);
    void EnablePedSpeech();
    void DisablePedSpeechForScriptSpeech(int16 Curtail);
    void EnablePedSpeechForScriptSpeech();
    bool CanPedHoldConversation();
    virtual int16 GetAllocatedVoice();
    bool IsSpeechDisabled()
    {
        return m_bSpeechDisabled;
    }
    bool IsSpeechDisabledForScriptedSpeech()
    {
        return m_bSpeechDisabledForScriptSpeech;
    }
    virtual bool WillPedChatAboutTopic(int16 ConversationTopic);
    virtual int16 GetPedType();
    int16 GetLastUsedGlobalSpeechContext();
    virtual bool IsPedFemaleForAudio();
    void StopCurrentSpeech();
    bool GetVoiceAndTypeFromModel(int32 iModel);
    bool GetVoiceAndTypeForSpecialPed(uint32 HashKey);
    bool GetSexFromModel(int32 iModel);
    void LoadAndPlaySpeech(uint32 StartTimeDelay);
    int16 GetSoundAndBankIDs(int16 GlobalSpeechContext, int16* pSpecificSpeechContext);
    bool GetSoundAndBankIDsForScriptedSpeech(tAudioEvent ScriptID);
    int16 GetSpecificSpeechContext(int16 GlobalSpeechContext, int16 m_PedType);
    bool IsGlobalContextPain(int16 GlobalSpeechContext);
    bool IsGlobalContextImportantForStreaming(int16 GlobalContext);
    bool IsGlobalContextImportantForWidescreen(int16 GlobalContext);
    bool IsGlobalContextImportantForInterupting(int16 GlobalContext);
    int16 CanWePlayGlobalSpeechContext(int16 GlobalSpeechContext);
    bool CanPedSayGlobalContext(int16 GlobalContext);
    int16 CanWePlayScriptedSpeech();
    uint32 GetNextPlayTime(int16 GlobalSpeechContext);
    void SetNextPlayTime(int16 GlobalSpeechContext);
    int16 GetNextMoodToUse(int16 LastMood);
    int16 GetVoiceForMood(int16 Mood);
    float GetSpeechContextVolumeOffset(int16 GlobalSpeechContext);
};

// 0x118 bytes: CAudioEngine has it at 0x1e38 and m_GlobalDoorAudioEntity at 0x1f50
class CAEPedlessSpeechAudioEntity : public CAEPedSpeechAudioEntity
{
    CAESound* SoundPtrs[5];
    CEntity* m_pEntityAttachedTo;

public:
    CAEPedlessSpeechAudioEntity();
    ~CAEPedlessSpeechAudioEntity() {}
    int16 AddSayEvent(tAudioEvent AudioEvent, int16 GlobalSpeechContext, CEntity* pEntityAttachedTo, uint32 StartTimeDelay, float Probability, bool OverideSilence,
                      bool bForceAudible, bool bFrontEnd);
    virtual void AddScriptSayEvent(tAudioEvent AudioEvent, tAudioEvent ScriptID, bool OverideSilence, bool bForceAudible, bool bFrontEnd) {}
    virtual void UpdateParameters(CAESound* pSound, int16 PlayTime);
    void Initialise();
    virtual void Terminate();
    virtual void PlayLoadedSound();
    virtual int16 GetAllocatedVoice()
    {
        return -1;
    }
    virtual bool WillPedChatAboutTopic(int16 ConversationTopic)
    {
        return false;
    }
    virtual int16 GetPedType()
    {
        return -1;
    }
    virtual bool IsPedFemaleForAudio()
    {
        return false;
    }

private:
    void StopCurrentSpeech();
};
