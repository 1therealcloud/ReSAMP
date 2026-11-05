.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fZero:byte
extern unk_8d35d4:byte
extern unk_8d35d8:byte
extern unk_8d35dc:byte
extern unk_8d35e0:byte
extern unk_8d35e4:byte
extern unk_8d35e8:byte
extern unk_8d35ec:byte
extern unk_8d35f0:byte
extern unk_8d35f4:byte
extern unk_8d35f8:byte
extern unk_8d35fc:byte
extern unk_8d3600:byte
extern unk_8d3604:byte
extern unk_8d3608:byte
extern unk_8d360c:byte
extern unk_8d3610:byte
extern unk_8d3614:byte
extern unk_8d3618:byte
extern unk_8d361c:byte
extern unk_8d3620:byte
extern unk_8d3624:byte
extern unk_8d3628:byte
extern unk_8d362c:byte
extern unk_8d3630:byte
extern unk_8d3634:byte
extern unk_8d3638:byte
extern unk_8d363c:byte
extern unk_c1cc2c:byte
extern unk_c1cc30:byte
extern unk_c1cc34:byte
public sub_6d4290
public loc_6d431d
public loc_6d433e
public loc_6d4358
public loc_6d4379
public loc_6d4393
public loc_6d43b4
public loc_6d43cb
public loc_6d43e9
public loc_6d4400
public loc_6d441e
public loc_6d4446
public loc_6d444e
public loc_6d44a4
public loc_6d44c4
public loc_6d44ec
.text segment byte public use32 'CODE'
sub_6d4290:
sub esp, 018h
mov dx, word ptr [ecx + 022h]
movsx ecx, dx
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 05Ch]
add eax, 09Ch
push esi
mov esi, dword ptr [eax]
mov dword ptr [esp + 4], esi
mov esi, dword ptr [eax + 4]
fld dword ptr [esp + 4]
mov eax, dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 8], esi
pop esi
fnstsw ax
test ah, 044h
db 0Fh,08Ah,07Ah,01h,00h,00h ; jp 0x6d444e
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Ah,065h,01h,00h,00h ; jp 0x6d444e
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Ah,050h,01h,00h,00h ; jp 0x6d444e
lea eax, [ecx - 01A9h]
cmp eax, 097h
db 0Fh,087h,0Fh,01h,00h,00h ; ja 0x6d441e
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6d44ec]
dd offset loc_6d44ec
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6d44c4]
dd offset loc_6d44c4
loc_6d431d:
mov eax, dword ptr ds:[unk_8d35d4]
mov ecx, dword ptr ds:[unk_8d35d8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_8d35dc]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], eax
jmp near ptr loc_6d444e
loc_6d433e:
mov ecx, dword ptr ds:[unk_8d35e0]
mov eax, dword ptr ds:[unk_8d35e4]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr ds:[unk_8d35e8]
jmp near ptr loc_6d4446
loc_6d4358:
mov eax, dword ptr ds:[unk_8d35ec]
mov ecx, dword ptr ds:[unk_8d35f0]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_8d35f4]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], eax
jmp near ptr loc_6d444e
loc_6d4379:
mov ecx, dword ptr ds:[unk_8d3604]
mov eax, dword ptr ds:[unk_8d3608]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr ds:[unk_8d360c]
jmp near ptr loc_6d4446
loc_6d4393:
mov eax, dword ptr ds:[unk_8d35f8]
mov ecx, dword ptr ds:[unk_8d35fc]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_8d3600]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], eax
jmp near ptr loc_6d444e
loc_6d43b4:
mov ecx, dword ptr ds:[unk_8d3610]
mov eax, dword ptr ds:[unk_8d3614]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr ds:[unk_8d3618]
jmp short loc_6d4446
loc_6d43cb:
mov eax, dword ptr ds:[unk_8d3628]
mov ecx, dword ptr ds:[unk_8d362c]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_8d3630]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], eax
jmp short loc_6d444e
loc_6d43e9:
mov ecx, dword ptr ds:[unk_c1cc2c]
mov eax, dword ptr ds:[unk_c1cc30]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr ds:[unk_c1cc34]
jmp short loc_6d4446
loc_6d4400:
mov eax, dword ptr ds:[unk_8d3634]
mov ecx, dword ptr ds:[unk_8d3638]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_8d363c]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], eax
jmp short loc_6d444e
loc_6d441e:
mov dword ptr [esp + 0Ch], 0
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr [esp + 014h]
loc_6d4446:
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], ecx
loc_6d444e:
cmp dx, 01DCh
jne short loc_6d44a4
mov edx, dword ptr [esp + 020h]
dec edx
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fld dword ptr ds:[unk_8d361c]
fmul st(0), st(1)
fld dword ptr ds:[unk_8d3620]
fmul st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr ds:[unk_8d3624]
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_6d44a4:
mov eax, dword ptr [esp + 01Ch]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 018h
ret 8
loc_6d44c4:
dd offset loc_6d431d
dd offset loc_6d4393
dd offset loc_6d4400
dd offset loc_6d43b4
dd offset loc_6d433e
dd offset loc_6d4358
dd offset loc_6d43cb
dd offset loc_6d4379
dd offset loc_6d43e9
dd offset loc_6d441e
loc_6d44ec:
db 00h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,01h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,02h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,03h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,04h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,05h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,06h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,07h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,08h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
