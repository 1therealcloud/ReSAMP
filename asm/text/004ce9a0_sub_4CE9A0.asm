.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public _sub_4CE9A0
public loc_4ce9ae
.text segment byte public use32 'CODE'
_sub_4CE9A0:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_4ce9ae
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
pop ecx
loc_4ce9ae:
ret
db 090h
.text ends
end
