.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CAEStreamingChannel9GetLengthEv
public loc_4f188e
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel9GetLengthEv:
mov ecx, dword ptr [ecx + 06006Ch]
test ecx, ecx
jne short loc_4f188e
or eax, 0FFFFFFFFh
ret
loc_4f188e:
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 8]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
