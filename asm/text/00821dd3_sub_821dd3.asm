.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?terminate@@YAXXZ:near
public sub_821dd3
public loc_821dfc
.text segment byte public use32 'CODE'
sub_821dd3:
mov eax, dword ptr [ebp - 014h]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [ebp - 020h]
cmp dword ptr [eax], 0E06D7363h
je short loc_821dfc
mov dword ptr [ebp - 024h], 0
mov eax, dword ptr [ebp - 024h]
ret
mov esp, dword ptr [ebp - 018h]
db 0EBh,0CBh ; jmp 0x821dc7
loc_821dfc:
call near ptr ?terminate@@YAXXZ
db 0CCh
.text ends
end
