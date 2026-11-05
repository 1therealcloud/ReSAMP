.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr9FreeAlignEPv:near
public _sub_4CEA40
public loc_4cea4e
.text segment byte public use32 'CODE'
_sub_4CEA40:
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_4cea4e
push eax
call near ptr _ZN10CMemoryMgr9FreeAlignEPv
pop ecx
loc_4cea4e:
ret
db 090h
.text ends
end
