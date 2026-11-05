.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CAEMP3BankLoader17IsSoundBankLoadedEts:near
public _ZN16CAEAudioHardware17IsSoundBankLoadedEts
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware17IsSoundBankLoadedEts:
mov ecx, dword ptr [ecx + 0D98h]
jmp near ptr _ZN16CAEMP3BankLoader17IsSoundBankLoadedEts
db 090h,090h,090h,090h,090h
.text ends
end
