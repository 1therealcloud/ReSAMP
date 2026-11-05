.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE:byte
public _ZN27CAEPoliceScannerAudioEntity13EnableScannerEv
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity13EnableScannerEv:
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
