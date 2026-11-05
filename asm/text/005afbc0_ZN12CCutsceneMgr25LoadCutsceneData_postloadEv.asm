.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _?CSDatFileLoaded:byte
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z13FindPlayerPedi:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _ZN10CDirectory8FindItemEPKcRjS2_:near
extern _ZN10CStreaming12MakeSpaceForEi:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN10CStreaming24IHaveUsedStreamingMemoryEv:near
extern _ZN10CStreaming25ImGonnaUseStreamingMemoryEv:near
extern _ZN11CPopulation20PedDensityMultiplierE:byte
extern _ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc:near
extern _ZN12CCutsceneMgr15ms_cutsceneNameE:byte
extern _ZN12CCutsceneMgr15ms_pCutsceneDirE:byte
extern _ZN12CCutsceneMgr16ms_cutsceneTimerE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
extern _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE:byte
extern _ZN20CAnimBlendAssocGroup18CreateAssociationsEPKcS1_S1_i:near
extern _ZN7CWanted13ClearQdCrimesEv:near
extern _ZN8CCarCtrl20CarDensityMultiplierE:byte
extern _ZN8CFileMgr4SeekEiii:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CMessages20ClearThisBigPrintNowEj:near
extern aS_dat:byte
extern aS_ifp:byte
extern data:byte
extern gString:byte
extern mode:byte
extern sprintf:near
extern sub_5b24d0:near
extern unk_b5f850:byte
extern unk_bc3288:byte
extern unk_bc38c8:byte
extern unk_bc4020:byte
public _ZN12CCutsceneMgr25LoadCutsceneData_postloadEv
public loc_5afc84
public loc_5afc8b
public loc_5afd0a
public loc_5afd11
public loc_5afd4d
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr25LoadCutsceneData_postloadEv:
sub esp, 8
push esi
push 0
call near ptr _ZN9CMessages20ClearThisBigPrintNowEj
push offset data
push 1
push 2
mov dword ptr ds:[_ZN11CPopulation20PedDensityMultiplierE], 0
mov dword ptr ds:[_ZN8CCarCtrl20CarDensityMultiplierE], 0
mov byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE], 0
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
push offset aS_ifp
push offset gString
mov esi, eax
call near ptr sprintf
add esp, 01Ch
lea eax, [esp + 8]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE]
push offset gString
call near ptr _ZN10CDirectory8FindItemEPKcRjS2_
test al, al
je short loc_5afc84
mov edx, dword ptr [esp + 8]
shl edx, 0Ah
push edx
call near ptr _ZN10CStreaming12MakeSpaceForEi
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
mov eax, dword ptr [esp + 8]
shl eax, 0Bh
push eax
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
push offset _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE
push 1
push esi
call near ptr _ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc
add esp, 018h
push 020h
push offset unk_bc38c8
push offset unk_bc3288
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
mov ecx, offset unk_bc4020
call near ptr _ZN20CAnimBlendAssocGroup18CreateAssociationsEPKcS1_S1_i
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
mov byte ptr ds:[unk_b5f850], 1
jmp short loc_5afc8b
loc_5afc84:
mov byte ptr ds:[unk_b5f850], 0
loc_5afc8b:
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
push offset mode
push offset data
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
push offset aS_dat
push offset gString
mov esi, eax
call near ptr sprintf
add esp, 01Ch
lea ecx, [esp + 8]
push ecx
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE]
lea edx, [esp + 8]
push edx
push offset gString
call near ptr _ZN10CDirectory8FindItemEPKcRjS2_
test al, al
je short loc_5afd0a
call near ptr _ZN10CStreaming25ImGonnaUseStreamingMemoryEv
mov eax, dword ptr [esp + 4]
push 0
shl eax, 0Bh
push eax
push esi
call near ptr _ZN8CFileMgr4SeekEiii
add esp, 0Ch
push esi
mov ecx, offset TheCamera
call near ptr sub_5b24d0
call near ptr _ZN10CStreaming24IHaveUsedStreamingMemoryEv
mov byte ptr ds:[_?CSDatFileLoaded], 1
jmp short loc_5afd11
loc_5afd0a:
mov byte ptr ds:[_?CSDatFileLoaded], 0
loc_5afd11:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
push -1
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE], 2
mov dword ptr ds:[_ZN12CCutsceneMgr16ms_cutsceneTimerE], 0
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 8
test eax, eax
pop esi
je short loc_5afd4d
mov eax, dword ptr [eax]
mov ecx, eax
call near ptr _ZN7CWanted13ClearQdCrimesEv
add esp, 8
ret
loc_5afd4d:
xor eax, eax
mov ecx, eax
call near ptr _ZN7CWanted13ClearQdCrimesEv
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
