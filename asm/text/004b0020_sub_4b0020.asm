.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern randomf:near
extern sub_4abba0:near
extern unk_858b44:byte
extern unk_858b90:byte
extern unk_858c24:byte
extern unk_858c80:byte
extern unk_858cc4:byte
extern unk_859000:byte
extern unk_85a5c0:byte
extern unk_85ab10:byte
extern unk_85ab14:byte
extern unk_85ab18:byte
extern unk_85ab1c:byte
extern unk_85ab20:byte
extern unk_85ab24:byte
extern unk_85ab28:byte
extern unk_85ab2c:byte
extern unk_85ab30:byte
extern unk_85b320:byte
extern unk_85b324:byte
extern unk_85b328:byte
public sub_4b0020
public loc_4b005a
public loc_4b0064
public loc_4b007f
public loc_4b00f2
public loc_4b00f9
public loc_4b0100
public loc_4b0107
public loc_4b010c
public loc_4b012a
public loc_4b015a
public loc_4b019d
public loc_4b01a7
public loc_4b01b8
public loc_4b01c1
public loc_4b01f8
public loc_4b01ff
public loc_4b0206
public loc_4b020d
public loc_4b0212
public loc_4b0236
public loc_4b0266
public loc_4b02c5
public loc_4b02d9
public loc_4b0393
public loc_4b03a8
public loc_4b0464
public loc_4b04c4
public loc_4b05cb
public loc_4b0623
public loc_4b0667
public loc_4b0674
public loc_4b0688
public loc_4b06c0
public loc_4b06d0
public loc_4b06e0
.text segment byte public use32 'CODE'
sub_4b0020:
sub esp, 028h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 03Ch]
fld dword ptr [edi + 08Ch]
mov esi, ecx
mov ecx, dword ptr [esi + 038h]
fdiv dword ptr [ecx + 08Ch]
mov eax, dword ptr [ecx + 0590h]
xor bl, bl
cmp eax, 9
mov ebp, 0Fh
fstp dword ptr [esp + 03Ch]
jne short loc_4b005a
mov bl, byte ptr [ecx + 0804h]
jmp short loc_4b0064
loc_4b005a:
test eax, eax
jne short loc_4b0064
mov bl, byte ptr [ecx + 0960h]
loc_4b0064:
movsx eax, byte ptr [esi + 036h]
cmp eax, 037h
db 0Fh,087h,054h,02h,00h,00h ; ja 0x4b02c5
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4b0688]
dd offset loc_4b0688
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b0674]
dd offset loc_4b0674
loc_4b007f:
lea ecx, [esi + 0Ch]
mov eax, dword ptr [ecx]
lea edx, [edi + 044h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr ds:[unk_85ab14]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr ds:[unk_85ab18]
push edx
push eax
call near ptr randomf
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_85ab10]
fmul dword ptr [esi + 01Ch]
fmul dword ptr [esp + 044h]
fmul dword ptr [esi + 024h]
fstp dword ptr [esp]
push ecx
fld dword ptr ds:[unk_85ab10]
mov ecx, edi
fmul dword ptr [esi + 018h]
fmul dword ptr [esp + 048h]
fmul dword ptr [esi + 024h]
fstp dword ptr [esp]
call near ptr sub_4abba0
mov ecx, dword ptr [esi + 038h]
mov dword ptr [edi + 0128h], ecx
movsx eax, byte ptr [esi + 034h]
cmp eax, 3
db 077h,021h ; ja 0x4b010c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b06c0]
dd offset loc_4b06c0
loc_4b00f2:
mov ebp, 01Ah
jmp short loc_4b010c
loc_4b00f9:
mov ebp, 017h
jmp short loc_4b010c
loc_4b0100:
mov ebp, 06Ah
jmp short loc_4b010c
loc_4b0107:
mov ebp, 016h
loc_4b010c:
test bl, bl
db 0Fh,085h,053h,05h,00h,00h ; jne 0x4b0667
or dword ptr [edi + 0470h], 080000000h
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 4
loc_4b012a:
fld dword ptr ds:[unk_85ab1c]
lea edx, [esi + 0Ch]
mov ecx, dword ptr [edx]
lea eax, [edi + 044h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esi + 038h]
cmp dword ptr [eax + 0594h], 0Ah
jne short loc_4b015a
fstp st(0)
fld dword ptr ds:[unk_85ab28]
loc_4b015a:
fld st(0)
push 0
fmul dword ptr [esi + 01Ch]
sub esp, 8
mov ecx, edi
fmul dword ptr [esp + 048h]
fmul dword ptr [esi + 024h]
fstp dword ptr [esp + 4]
fmul dword ptr [esi + 018h]
fmul dword ptr [esp + 048h]
fmul dword ptr [esi + 024h]
fstp dword ptr [esp]
call near ptr sub_4abba0
mov ecx, dword ptr [esi + 038h]
mov eax, dword ptr [ecx + 0594h]
cmp eax, 0Ah
jne short loc_4b019d
mov edx, dword ptr ds:[unk_85ab2c]
mov dword ptr [esp + 010h], edx
jmp short loc_4b01a7
loc_4b019d:
mov ecx, dword ptr ds:[unk_85ab20]
mov dword ptr [esp + 010h], ecx
loc_4b01a7:
cmp eax, 0Ah
jne short loc_4b01b8
mov edx, dword ptr ds:[unk_85ab30]
mov dword ptr [esp + 03Ch], edx
jmp short loc_4b01c1
loc_4b01b8:
mov eax, dword ptr ds:[unk_85ab24]
mov dword ptr [esp + 03Ch], eax
loc_4b01c1:
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 010h]
push ecx
push edx
call near ptr randomf
fmul dword ptr ds:[unk_85b328]
add esp, 8
fadd dword ptr [edi + 04Ch]
fstp dword ptr [edi + 04Ch]
mov eax, dword ptr [esi + 038h]
mov dword ptr [edi + 0128h], eax
movsx eax, byte ptr [esi + 034h]
cmp eax, 3
db 077h,021h ; ja 0x4b0212
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b06d0]
dd offset loc_4b06d0
loc_4b01f8:
mov ebp, 01Ah
jmp short loc_4b0212
loc_4b01ff:
mov ebp, 017h
jmp short loc_4b0212
loc_4b0206:
mov ebp, 018h
jmp short loc_4b0212
loc_4b020d:
mov ebp, 016h
loc_4b0212:
mov eax, dword ptr [edi + 0470h]
or eax, 080000000h
mov ecx, edi
mov dword ptr [edi + 0470h], eax
call near ptr _ZNK4CPed8IsPlayerEv
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 4
loc_4b0236:
lea ecx, [esi + 0Ch]
mov eax, dword ptr [ecx]
lea edx, [edi + 044h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 038h]
mov ebp, 0BFh
mov dword ptr [edi + 0128h], edx
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 4
loc_4b0266:
fld dword ptr [ecx + 044h]
lea eax, [edi + 044h]
fmul dword ptr ds:[unk_858cc4]
mov ebp, 078h
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 048h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 04Ch]
mov ecx, dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cc4]
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 8], ecx
mov dword ptr [edi + 04Ch], 0
mov edx, dword ptr [esi + 038h]
mov dword ptr [edi + 0128h], edx
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 4
loc_4b02c5:
movsx eax, byte ptr [esi + 034h]
cmp eax, 3
db 0Fh,087h,095h,03h,00h,00h ; ja 0x4b0667
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b06e0]
dd offset loc_4b06e0
loc_4b02d9:
fld dword ptr [ecx + 04Ch]
mov ebp, 06Ah
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85b324]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp near ptr loc_4b0393
mov ecx, dword ptr [ecx + 014h]
fld dword ptr [ecx + 020h]
sub esp, 0Ch
fmul dword ptr ds:[unk_858c80]
mov eax, esp
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [ecx + 028h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 040h]
fld dword ptr [ecx + 010h]
fmul dword ptr ds:[unk_85a5c0]
fld dword ptr [ecx + 014h]
fmul dword ptr ds:[unk_85a5c0]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 018h]
fmul dword ptr ds:[unk_85a5c0]
fstp dword ptr [esp + 034h]
fadd st(0), st(2)
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
mov dword ptr [eax], ecx
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fstp st(0)
mov dword ptr [eax + 4], edx
fstp st(0)
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_4b0393:
mov edx, dword ptr [esi + 038h]
mov dword ptr [edi + 0128h], edx
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 4
loc_4b03a8:
fld dword ptr [ecx + 04Ch]
add ecx, 044h
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85b324]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_4b0464
fld dword ptr [ecx]
lea eax, [edi + 044h]
fmul dword ptr ds:[unk_858c24]
mov ebp, 019h
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c24]
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi + 038h]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 020h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 034h]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858b44]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_858b44]
jmp near ptr loc_4b0623
loc_4b0464:
mov eax, dword ptr [ecx]
lea edx, [edi + 044h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 038h]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 020h]
mov ebp, 016h
fmul dword ptr ds:[unk_858b90]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[unk_858b90]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 034h]
fld dword ptr [eax]
fmul dword ptr ds:[unk_859000]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_859000]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_859000]
jmp near ptr loc_4b0623
loc_4b04c4:
fld dword ptr [ecx + 04Ch]
add ecx, 044h
fld dword ptr [ecx + 4]
lea edx, [edi + 044h]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85b324]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_4b05cb
fld dword ptr [ecx]
sub esp, 0Ch
fmul dword ptr ds:[unk_858c24]
mov ebp, 01Bh
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c24]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [esi + 038h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 020h]
mov edx, esp
fmul dword ptr ds:[unk_858c80]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 040h]
fld dword ptr [eax]
fmul dword ptr ds:[unk_85a5c0]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_85a5c0]
fstp dword ptr [esp + 030h]
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_85a5c0]
fstp dword ptr [esp + 034h]
fadd st(0), st(2)
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
mov dword ptr [edx], eax
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fstp st(0)
mov dword ptr [edx + 4], ecx
fstp st(0)
mov ecx, edi
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 4
loc_4b05cb:
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 038h]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 020h]
mov ebp, 017h
fmul dword ptr ds:[unk_858b90]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[unk_858b90]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 034h]
fld dword ptr [eax]
fmul dword ptr ds:[unk_85b320]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_85b320]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_85b320]
loc_4b0623:
fstp dword ptr [esp + 028h]
sub esp, 0Ch
fadd st(0), st(2)
mov eax, esp
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
mov dword ptr [eax], ecx
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fstp st(0)
mov dword ptr [eax + 4], edx
fstp st(0)
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_4b0667:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
add esp, 028h
ret 4
nop
loc_4b0674:
dd offset loc_4b0236
dd offset loc_4b012a
dd offset loc_4b0266
dd offset loc_4b007f
dd offset loc_4b02c5
loc_4b0688:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,01h,04h,04h,04h,02h,03h,00h
loc_4b06c0:
dd offset loc_4b00f2
dd offset loc_4b00f9
dd offset loc_4b0100
dd offset loc_4b0107
loc_4b06d0:
dd offset loc_4b01f8
dd offset loc_4b01ff
dd offset loc_4b0206
dd offset loc_4b020d
loc_4b06e0:
dd offset loc_4b02d9
dd offset loc_4b03a8
dd offset loc_4b03a8
dd offset loc_4b04c4
.text ends
end
