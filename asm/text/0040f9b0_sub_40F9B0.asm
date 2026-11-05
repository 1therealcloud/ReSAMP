.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
public _sub_40F9B0
.text segment byte public use32 'CODE'
_sub_40F9B0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov cl, byte ptr [esi + 029h]
or cl, 2
push 0
push eax
mov byte ptr [esi + 029h], cl
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [esi + 02Ch], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
