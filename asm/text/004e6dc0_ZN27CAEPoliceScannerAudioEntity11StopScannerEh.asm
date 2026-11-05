.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv:near
extern _ZN27CAEPoliceScannerAudioEntity8s_pSoundE:byte
extern _ZN8CAESound18StopSoundAndForgetEv:near
public _ZN27CAEPoliceScannerAudioEntity11StopScannerEh
public loc_4e6df2
public loc_4e6df7
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity11StopScannerEh:
cmp word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 0
je short loc_4e6df7
mov al, byte ptr [esp + 4]
test al, al
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE], 1
je short loc_4e6df7
mov ecx, dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity8s_pSoundE]
test ecx, ecx
je short loc_4e6df2
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity8s_pSoundE], 0
loc_4e6df2:
jmp near ptr _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv
loc_4e6df7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
