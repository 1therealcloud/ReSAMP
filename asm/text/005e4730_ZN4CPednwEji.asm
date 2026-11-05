.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPed__allocateAtHandle:near
extern _ZN6CPools11ms_pPedPoolE:byte
public _ZN4CPednwEji
.text segment byte public use32 'CODE'
_ZN4CPednwEji:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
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
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
