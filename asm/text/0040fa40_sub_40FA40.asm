.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public _sub_40FA40
public loc_40fa58
public loc_40fa5f
.text segment byte public use32 'CODE'
_sub_40FA40:
push esi
mov esi, dword ptr [ecx + 02Ch]
test esi, esi
je short loc_40fa5f
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_40fa58
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_40fa58:
mov dword ptr [esi + 01Ch], 0
loc_40fa5f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
