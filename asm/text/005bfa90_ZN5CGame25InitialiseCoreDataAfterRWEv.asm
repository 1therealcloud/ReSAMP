.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN10CTimeCycle10InitialiseEb:near
extern _ZN12CAudioEngine10InitialiseEv:near
extern _ZN14BreakManager_c4InitEv:near
extern _ZN14CTempColModels10InitialiseEv:near
extern _ZN14SurfaceInfos_c4InitEv:near
extern _ZN16IKChainManager_c4InitEv:near
extern _ZN16cHandlingDataMgr16LoadHandlingDataEv:near
extern _ZN17BoneNodeManager_c4InitEv:near
extern _ZN17CVehicleRecording17InitAtStartOfGameEv:near
extern _ZN9CPedStats10InitialiseEv:near
extern _ZN9CPopCycle10InitialiseEv:near
extern g_boneNodeMan:byte
extern g_breakMan:byte
extern g_ikChainMan:byte
extern g_surfaceInfos:byte
extern mod_HandlingManager:byte
extern unk_c2b9cc:byte
extern unk_c2b9d0:byte
extern unk_c2b9d4:byte
extern unk_c2b9d8:byte
public _ZN5CGame25InitialiseCoreDataAfterRWEv
public loc_5bfb02
public loc_5bfb05
.text segment byte public use32 'CODE'
_ZN5CGame25InitialiseCoreDataAfterRWEv:
call near ptr _ZN14CTempColModels10InitialiseEv
mov ecx, offset mod_HandlingManager
call near ptr _ZN16cHandlingDataMgr16LoadHandlingDataEv
mov ecx, offset g_surfaceInfos
mov dword ptr ds:[mod_HandlingManager], 03DCCCCCDh
mov dword ptr ds:[unk_c2b9cc], 03F666666h
mov dword ptr ds:[unk_c2b9d0], 03F800000h
mov dword ptr ds:[unk_c2b9d4], 03F4CCCCDh
mov dword ptr ds:[unk_c2b9d8], 03F7AE148h
call near ptr _ZN14SurfaceInfos_c4InitEv
call near ptr _ZN9CPedStats10InitialiseEv
push 0
call near ptr _ZN10CTimeCycle10InitialiseEb
add esp, 4
call near ptr _ZN9CPopCycle10InitialiseEv
call near ptr _ZN17CVehicleRecording17InitAtStartOfGameEv
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine10InitialiseEv
test al, al
jne short loc_5bfb05
loc_5bfb02:
xor al, al
ret
loc_5bfb05:
mov ecx, offset g_breakMan
call near ptr _ZN14BreakManager_c4InitEv
test al, al
je short loc_5bfb02
mov ecx, offset g_boneNodeMan
call near ptr _ZN17BoneNodeManager_c4InitEv
test al, al
je short loc_5bfb02
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c4InitEv
neg al
sbb al, al
inc al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
