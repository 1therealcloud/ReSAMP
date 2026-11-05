.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEStreamingChannel9SetBassEQEaf:near
public _ZN16CAEAudioHardware14SetBassSettingEaf
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware14SetBassSettingEaf:
mov eax, dword ptr [esp + 4]
movsx edx, al
mov dword ptr [ecx + 0D90h], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 0D94h], edx
mov ecx, dword ptr [ecx + 0E10h]
mov dword ptr [esp + 4], eax
jmp near ptr _ZN19CAEStreamingChannel9SetBassEQEaf
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
