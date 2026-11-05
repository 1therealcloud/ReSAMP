.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEBankLoader16GetSoundHeadroomEts:near
public _ZN16CAEAudioHardware16GetSoundHeadroomEts
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware16GetSoundHeadroomEts:
mov ecx, dword ptr [ecx + 0D98h]
jmp near ptr _ZN13CAEBankLoader16GetSoundHeadroomEts
db 090h,090h,090h,090h,090h
.text ends
end
