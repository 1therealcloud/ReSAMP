.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AERadioTrackManager:byte
extern AESoundManager:byte
extern CAECutsceneTrackManager:byte
extern _ZN12CAudioEngine28SetEffectsFaderScalingFactorEf:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN14CLoadingScreen5PauseEv:near
extern _ZN14CLoadingScreen8ContinueEv:near
extern _ZN15CAEAudioUtility16StaticInitialiseEv:near
extern _ZN15CAESoundManager10InitialiseEv:near
extern _ZN16CAEAudioHardware10InitialiseEv:near
extern _ZN17CAEPedAudioEntity16StaticInitialiseEv:near
extern _ZN18CAEDoorAudioEntity16StaticInitialiseEv:near
extern _ZN18CAEFireAudioEntity16StaticInitialiseEv:near
extern _ZN20CAERadioTrackManager10InitialiseEi:near
extern _ZN20CAEScriptAudioEntity10InitialiseEv:near
extern _ZN21CAEVehicleAudioEntity16StaticInitialiseEv:near
extern _ZN21CAEWeatherAudioEntity16StaticInitialiseEv:near
extern _ZN22CAEFrontendAudioEntity10InitialiseEv:near
extern _ZN23CAECollisionAudioEntity10InitialiseEv:near
extern _ZN23CAEExplosionAudioEntity16StaticInitialiseEv:near
extern _ZN23CAEPedSpeechAudioEntity16StaticInitialiseEv:near
extern _ZN27CAEPedlessSpeechAudioEntity10InitialiseEv:near
extern _ZN27CAEPoliceScannerAudioEntity16StaticInitialiseEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _Znaj:near
extern aAudioConfigEve:byte
extern aR:byte
extern unk_8ac160:byte
extern unk_8ac164:byte
extern unk_8ac174:byte
extern unk_8ac178:byte
extern unk_8ac17c:byte
extern unk_8ac180:byte
extern unk_8ac184:byte
extern unk_8ae555:byte
extern unk_8ae558:byte
extern unk_8ae55c:byte
extern unk_8ae560:byte
extern unk_8ae564:byte
extern unk_8ae568:byte
extern unk_8ae56c:byte
extern unk_8ae570:byte
extern unk_b5f944:byte
extern unk_b5f948:byte
public _ZN12CAudioEngine10InitialiseEv
public loc_5b9c78
public loc_5b9c90
public loc_5b9caa
public loc_5b9cbb
public loc_5b9cbe
public loc_5b9cc1
public loc_5b9da5
public loc_5b9dab
.text segment byte public use32 'CODE'
_ZN12CAudioEngine10InitialiseEv:
push esi
mov esi, ecx
call near ptr _ZN14CLoadingScreen5PauseEv
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware10InitialiseEv
test al, al
jne short loc_5b9c78
pop esi
ret
loc_5b9c78:
push ebx
mov edx, 1
xor ebx, ebx
cmp word ptr ds:[unk_b5f944], dx
push edi
jb short loc_5b9cbb
xor eax, eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b9c90:
movzx ecx, word ptr [eax*2 + unk_b5f948]
cmp ecx, ebx
jle short loc_5b9caa
add eax, ecx
cmp eax, 040h
jl short loc_5b9c90
or edi, 0FFFFFFFFh
mov eax, edi
jmp short loc_5b9cc1
loc_5b9caa:
mov word ptr [eax*2 + unk_b5f948], dx
dec word ptr ds:[unk_b5f944]
jmp short loc_5b9cbe
loc_5b9cbb:
or eax, 0FFFFFFFFh
loc_5b9cbe:
or edi, 0FFFFFFFFh
loc_5b9cc1:
movsx eax, ax
push eax
mov ecx, offset AERadioTrackManager
mov dword ptr [esi + 4], eax
call near ptr _ZN20CAERadioTrackManager10InitialiseEi
test al, al
je near ptr loc_5b9da5
mov eax, dword ptr [esi + 4]
mov dword ptr ds:[unk_8ae558], eax
mov eax, 8
mov dword ptr ds:[unk_8ae55c], eax
mov byte ptr ds:[CAECutsceneTrackManager], bl
mov byte ptr ds:[unk_8ae555], bl
mov byte ptr ds:[unk_8ae570], bl
mov dword ptr ds:[unk_8ae560], edi
mov dword ptr ds:[unk_8ae564], edi
mov dword ptr ds:[unk_8ae568], ebx
mov dword ptr ds:[unk_8ae56c], ebx
mov ecx, dword ptr [esi + 4]
mov dword ptr ds:[unk_8ac160], ecx
mov ecx, offset AESoundManager
mov dword ptr ds:[unk_8ac164], eax
mov dword ptr ds:[unk_8ac174], 0C2C80000h
mov dword ptr ds:[unk_8ac178], 03F800000h
mov byte ptr ds:[unk_8ac184], 3
mov dword ptr ds:[unk_8ac17c], edi
mov dword ptr ds:[unk_8ac180], edi
call near ptr _ZN15CAESoundManager10InitialiseEv
test al, al
je short loc_5b9da5
push 0B159h
call near ptr _Znaj
push offset aR
push offset aAudioConfigEve
mov dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE], eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
add esp, 0Ch
cmp edi, ebx
je short loc_5b9da5
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
push 0B159h
push edx
push edi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
cmp eax, 0B159h
push edi
je short loc_5b9dab
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_5b9da5:
pop edi
pop ebx
xor al, al
pop esi
ret
loc_5b9dab:
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
lea ecx, [esi + 0B4h]
call near ptr _ZN22CAEFrontendAudioEntity10InitialiseEv
push ebx
mov ecx, esi
call near ptr _ZN12CAudioEngine28SetEffectsFaderScalingFactorEf
call near ptr _ZN15CAEAudioUtility16StaticInitialiseEv
call near ptr _ZN17CAEPedAudioEntity16StaticInitialiseEv
call near ptr _ZN23CAEPedSpeechAudioEntity16StaticInitialiseEv
call near ptr _ZN21CAEVehicleAudioEntity16StaticInitialiseEv
call near ptr _ZN23CAEExplosionAudioEntity16StaticInitialiseEv
call near ptr _ZN21CAEWeatherAudioEntity16StaticInitialiseEv
call near ptr _ZN18CAEDoorAudioEntity16StaticInitialiseEv
call near ptr _ZN18CAEFireAudioEntity16StaticInitialiseEv
call near ptr _ZN27CAEPoliceScannerAudioEntity16StaticInitialiseEv
lea ecx, [esi + 02A0h]
call near ptr _ZN20CAEScriptAudioEntity10InitialiseEv
lea ecx, [esi + 01E38h]
call near ptr _ZN27CAEPedlessSpeechAudioEntity10InitialiseEv
lea ecx, [esi + 04BCh]
call near ptr _ZN23CAECollisionAudioEntity10InitialiseEv
mov byte ptr [esi + 2], 0FFh
mov byte ptr [esi], bl
mov byte ptr [esi + 1], bl
call near ptr _ZN14CLoadingScreen8ContinueEv
pop edi
pop ebx
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
