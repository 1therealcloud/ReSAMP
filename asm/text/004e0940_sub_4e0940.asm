.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZdlPv:near
public sub_4e0940
public loc_4e095d
public loc_4e096d
.text segment byte public use32 'CODE'
sub_4e0940:
push esi
mov esi, ecx
cmp byte ptr [esi], 0
je short loc_4e095d
mov eax, dword ptr [esi + 0Ch]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
mov ecx, dword ptr [esi + 010h]
push ecx
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 8
loc_4e095d:
mov esi, dword ptr [esi + 018h]
test esi, esi
je short loc_4e096d
push esi
call near ptr _ZdlPv
add esp, 4
loc_4e096d:
pop esi
ret
db 090h
.text ends
end
