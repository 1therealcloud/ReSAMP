.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE:byte
extern _ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern unk_b61cf8:byte
extern unk_b61d10:byte
extern unk_b61d50:byte
public _ZN27CAEPoliceScannerAudioEntity16StaticInitialiseEv
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity16StaticInitialiseEv:
xor eax, eax
mov dword ptr ds:[unk_b61d50], eax
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE], al
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], ax
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE], eax
mov dword ptr ds:[unk_b61d10], eax
mov dword ptr ds:[unk_b61cf8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
