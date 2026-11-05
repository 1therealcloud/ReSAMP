.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CVehicle__allocateByHandle:near
public _sub_6E2A30
.text segment byte public use32 'CODE'
_sub_6E2A30:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
push esi
mov esi, eax
sar esi, 8
imul esi, esi, 0A18h
push eax
add esi, edx
call near ptr _CPool_CVehicle__allocateByHandle
mov eax, esi
pop esi
ret 4
.text ends
end
