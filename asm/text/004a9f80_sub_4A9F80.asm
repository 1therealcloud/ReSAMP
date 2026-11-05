.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern unk_a9af2c:byte
public _sub_4A9F80
public loc_4a9f9a
.text segment byte public use32 'CODE'
_sub_4A9F80:
mov eax, dword ptr [esp + 8]
test eax, eax
jne short loc_4a9f9a
mov eax, dword ptr [esp + 4]
push 4
push eax
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
ret
loc_4a9f9a:
mov dword ptr [esp + 8], 0
jmp near ptr _ZN10CMemoryMgr6MallocEj
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
