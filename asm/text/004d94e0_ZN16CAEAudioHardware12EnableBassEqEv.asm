.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEStreamingChannel9SetBassEQEaf:near
public _ZN16CAEAudioHardware12EnableBassEqEv
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware12EnableBassEqEv:
mov eax, dword ptr [ecx + 0D94h]
xor edx, edx
mov dl, byte ptr [ecx + 0D90h]
mov ecx, dword ptr [ecx + 0E10h]
push eax
push edx
call near ptr _ZN19CAEStreamingChannel9SetBassEQEaf
ret
db 090h,090h,090h,090h
.text ends
end
