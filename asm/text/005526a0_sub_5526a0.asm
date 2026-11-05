.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public sub_5526a0
public loc_5526db
public loc_5526f1
public loc_5526ff
public loc_552713
public loc_552729
public loc_552737
public loc_55274b
public loc_55274f
public loc_55278e
public loc_552798
.text segment byte public use32 'CODE'
sub_5526a0:
sub esp, 010h
mov eax, ecx
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [ecx + 024h]
test eax, eax
mov dword ptr [esp + 8], edx
db 0Fh,084h,0C3h,00h,00h,00h ; je 0x55278e
mov eax, dword ptr [esp + 018h]
cmp eax, 3
db 077h,077h ; ja 0x55274b
db 0FFh,024h,085h,098h,027h,055h,00h ; jmp dword ptr [eax*4 + 0x552798]
loc_5526db:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fld dword ptr [esp + 8]
fadd st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
jmp short loc_5526ff
loc_5526f1:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
loc_5526ff:
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
jmp short loc_55274f
loc_552713:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fld dword ptr [esp + 8]
fadd st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
jmp short loc_552737
loc_552729:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
loc_552737:
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
jmp short loc_55274f
loc_55274b:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_55274f:
mov ecx, dword ptr [esp + 014h]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
je short loc_55278e
fld dword ptr [esp + 8]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jnp short loc_55278e
fld dword ptr [esp + 0Ch]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
je short loc_55278e
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_55278e
mov al, 1
add esp, 010h
ret 8
loc_55278e:
xor al, al
add esp, 010h
ret 8
db 08Bh,0FFh
loc_552798:
dd offset loc_5526db
db 0F1h,026h,055h,00h,013h,027h,055h,00h,029h,027h,055h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
