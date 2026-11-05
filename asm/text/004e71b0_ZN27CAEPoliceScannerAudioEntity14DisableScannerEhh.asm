.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity11StopScannerEh:near
extern _ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE:byte
extern _ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
public _ZN27CAEPoliceScannerAudioEntity14DisableScannerEhh
public loc_4e71dd
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity14DisableScannerEhh:
mov al, byte ptr [esp + 4]
test al, al
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE], 1
je short loc_4e71dd
cmp word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 0
je short loc_4e71dd
mov eax, dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE]
test eax, eax
je short loc_4e71dd
mov eax, dword ptr [esp + 8]
push eax
call near ptr _ZN27CAEPoliceScannerAudioEntity11StopScannerEh
pop ecx
loc_4e71dd:
ret
db 090h,090h
.text ends
end
