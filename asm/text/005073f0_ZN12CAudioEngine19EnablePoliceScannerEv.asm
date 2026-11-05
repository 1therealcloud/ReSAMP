.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity13EnableScannerEv:near
public _ZN12CAudioEngine19EnablePoliceScannerEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine19EnablePoliceScannerEv:
jmp near ptr _ZN27CAEPoliceScannerAudioEntity13EnableScannerEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
