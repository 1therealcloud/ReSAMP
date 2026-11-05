.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
public _ZN10CMemoryMgr6MallocEj
.text segment byte public use32 'CODE'
_ZN10CMemoryMgr6MallocEj:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _malloc
add esp, 4
ret
db 090h,090h
.text ends
end
