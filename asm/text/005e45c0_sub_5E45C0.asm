.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPed__allocateAtHandle:near
public _sub_5E45C0
.text segment byte public use32 'CODE'
_sub_5E45C0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
push esi
mov esi, eax
sar esi, 8
imul esi, esi, 07C4h
push eax
add esi, edx
call near ptr _CPool_CPed__allocateAtHandle
mov eax, esi
pop esi
ret 4
.text ends
end
