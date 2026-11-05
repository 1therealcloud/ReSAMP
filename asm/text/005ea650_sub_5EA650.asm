.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA650
.text segment byte public use32 'CODE'
_sub_5EA650:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [edx]
xor ecx, ecx
cmp eax, esi
setne cl
mov al, cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
