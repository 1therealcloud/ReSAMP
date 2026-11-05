.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CObject__allocateAtHandle:near
public _sub_5A1C00
.text segment byte public use32 'CODE'
_sub_5A1C00:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
push esi
mov esi, eax
sar esi, 8
imul esi, esi, 019Ch
push eax
add esi, edx
call near ptr _CPool_CObject__allocateAtHandle
mov eax, esi
pop esi
ret 4
.text ends
end
