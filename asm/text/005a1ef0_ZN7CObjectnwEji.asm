.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CObject__allocateAtHandle:near
extern _ZN6CPools14ms_pObjectPoolE:byte
public _ZN7CObjectnwEji
.text segment byte public use32 'CODE'
_ZN7CObjectnwEji:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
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
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
