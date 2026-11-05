.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CAEStreamingChannel16GetActiveTrackIDEv
public loc_4f1a4f
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel16GetActiveTrackIDEv:
mov ecx, dword ptr [ecx + 06006Ch]
test ecx, ecx
je short loc_4f1a4f
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 01Ch]
loc_4f1a4f:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
