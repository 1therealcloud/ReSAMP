.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _realloc:near
public _ZN10CMemoryMgr7ReallocEPvj
.text segment byte public use32 'CODE'
_ZN10CMemoryMgr7ReallocEPvj:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
call near ptr _realloc
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
