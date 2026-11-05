.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE:byte
extern _ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv:near
extern _ZN27CAEPoliceScannerAudioEntity8s_pSoundE:byte
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _ZTV27CAEPoliceScannerAudioEntity:byte
extern _eh_handler_4e6e00:near
public _ZN27CAEPoliceScannerAudioEntityD2Ev
public loc_4e6e5d
public loc_4e6e62
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntityD2Ev:
push -1
push offset _eh_handler_4e6e00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV27CAEPoliceScannerAudioEntity
cmp dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE], esi
mov dword ptr [esp + 010h], 0
jne short loc_4e6e62
cmp word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 0
je short loc_4e6e62
mov ecx, dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity8s_pSoundE]
test ecx, ecx
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE], 1
je short loc_4e6e5d
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity8s_pSoundE], 0
loc_4e6e5d:
call near ptr _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv
loc_4e6e62:
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
