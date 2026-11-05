.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
public _ZN10CMemoryMgr11MallocAlignEjj
.text segment byte public use32 'CODE'
_ZN10CMemoryMgr11MallocAlignEjj:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
add eax, esi
push eax
call near ptr _malloc
mov ecx, eax
lea eax, [ecx + esi*1]
add esp, 4
dec esi
not esi
and eax, esi
mov dword ptr [eax - 4], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
