.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CAEMP3BankLoader9LoadSoundEtts:near
public _ZN16CAEAudioHardware9LoadSoundEtts
public loc_4d8ee2
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware9LoadSoundEtts:
mov al, byte ptr [ecx + 1]
test al, al
jne short loc_4d8ee2
mov ecx, dword ptr [ecx + 0D98h]
jmp near ptr _ZN16CAEMP3BankLoader9LoadSoundEtts
loc_4d8ee2:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
