.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _calloc:near
public _ZN10CMemoryMgr6CallocEjj
.text segment byte public use32 'CODE'
_ZN10CMemoryMgr6CallocEjj:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
call near ptr _calloc
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
