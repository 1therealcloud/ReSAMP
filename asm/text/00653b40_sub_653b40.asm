.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern sub_5f3bc0:near
public sub_653b40
public loc_653b62
public loc_653b6c
public loc_653b77
public loc_653bb2
public loc_653bbc
public loc_653bc7
public loc_653bd6
public loc_653bf8
.text segment byte public use32 'CODE'
sub_653b40:
mov eax, dword ptr [esp + 8]
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 01Ch]
push esi
push eax
call near ptr sub_5f3bc0
add esp, 8
cmp eax, 3
db 077h,07Bh ; ja 0x653bd6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x653bf8]
dd offset loc_653bf8
loc_653b62:
mov esi, dword ptr [esi + 014h]
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
jmp short loc_653b77
loc_653b6c:
mov esi, dword ptr [esi + 014h]
add esi, 010h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
loc_653b77:
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 4], ecx
fld dword ptr [esp + 4]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 0Ch]
jmp short loc_653bd6
loc_653bb2:
mov esi, dword ptr [esi + 014h]
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
jmp short loc_653bc7
loc_653bbc:
mov esi, dword ptr [esi + 014h]
add esi, 010h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
loc_653bc7:
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
loc_653bd6:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 4]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
pop esi
add esp, 0Ch
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_653bf8:
dd offset loc_653bbc
dd offset loc_653b62
dd offset loc_653b6c
dd offset loc_653bb2
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
