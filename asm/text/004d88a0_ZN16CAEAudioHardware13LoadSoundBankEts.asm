.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CAEMP3BankLoader13LoadSoundBankEts:near
public _ZN16CAEAudioHardware13LoadSoundBankEts
public loc_4d88b2
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware13LoadSoundBankEts:
mov al, byte ptr [ecx + 1]
test al, al
jne short loc_4d88b2
mov ecx, dword ptr [ecx + 0D98h]
jmp near ptr _ZN16CAEMP3BankLoader13LoadSoundBankEts
loc_4d88b2:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
