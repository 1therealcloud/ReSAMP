.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72F5E0
.text segment byte public use32 'CODE'
_sub_72F5E0:
mov eax, dword ptr [ecx + 040h]
mov edx, dword ptr [esp + 4]
mov edx, dword ptr [edx]
mov dword ptr [ecx + eax*4], edx
inc dword ptr [ecx + 040h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
