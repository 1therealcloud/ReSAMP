.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public _SimpleBuffer__free
public loc_4a9c8d
.text segment byte public use32 'CODE'
_SimpleBuffer__free:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_4a9c8d
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
pop ecx
loc_4a9c8d:
ret
db 090h,090h
.text ends
end
