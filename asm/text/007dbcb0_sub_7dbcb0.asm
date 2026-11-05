.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aChrm:byte
extern aInvalidChrmBlu:byte
extern aInvalidChrmGre:byte
extern aInvalidChrmRed:byte
extern aInvalidChrmWhi:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern unk_859060:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_8830b8:byte
extern unk_883268:byte
public sub_7dbcb0
public loc_7dc1db
public loc_7dc1f1
public loc_7dc207
public loc_7dc21d
.text segment byte public use32 'CODE'
sub_7dbcb0:
fld qword ptr [esp + 8]
fcomp qword ptr ds:[unk_859ef8]
sub esp, 02Ch
fnstsw ax
test ah, 5
jnp near ptr loc_7dc21d
fld qword ptr [esp + 034h]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc21d
fld qword ptr [esp + 03Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jnp near ptr loc_7dc21d
fld qword ptr [esp + 03Ch]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc21d
fld qword ptr [esp + 034h]
fadd qword ptr [esp + 03Ch]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc21d
fld qword ptr [esp + 034h]
fmul qword ptr ds:[unk_8830b8]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 4]
fnstcw word ptr [esp + 2]
fld dword ptr [esp + 4]
mov ax, word ptr [esp + 2]
or ah, 0Ch
mov word ptr [esp + 034h], ax
fldcw word ptr [esp + 034h]
fistp dword ptr [esp + 8]
fldcw word ptr [esp + 2]
mov eax, dword ptr [esp + 8]
fld qword ptr [esp + 03Ch]
fmul qword ptr ds:[unk_8830b8]
mov ecx, eax
mov edx, eax
shr ecx, 018h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 8]
mov byte ptr [esp + 0Ch], cl
mov ecx, eax
shr edx, 010h
shr ecx, 8
mov byte ptr [esp + 0Dh], dl
mov byte ptr [esp + 0Eh], cl
mov byte ptr [esp + 0Fh], al
fnstcw word ptr [esp + 03Ch]
fld dword ptr [esp + 8]
mov ax, word ptr [esp + 03Ch]
or ah, 0Ch
mov word ptr [esp + 034h], ax
fldcw word ptr [esp + 034h]
fistp dword ptr [esp + 4]
fldcw word ptr [esp + 03Ch]
mov eax, dword ptr [esp + 4]
fld qword ptr [esp + 044h]
fcomp qword ptr ds:[unk_859ef8]
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 010h], dl
mov edx, eax
mov byte ptr [esp + 013h], al
fnstsw ax
shr ecx, 010h
shr edx, 8
test ah, 5
mov byte ptr [esp + 011h], cl
mov byte ptr [esp + 012h], dl
jnp near ptr loc_7dc207
fld qword ptr [esp + 044h]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc207
fld qword ptr [esp + 04Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jnp near ptr loc_7dc207
fld qword ptr [esp + 04Ch]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc207
fld qword ptr [esp + 044h]
fadd qword ptr [esp + 04Ch]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc207
fld qword ptr [esp + 044h]
fmul qword ptr ds:[unk_8830b8]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 044h]
fnstcw word ptr [esp + 03Ch]
fld dword ptr [esp + 044h]
mov ax, word ptr [esp + 03Ch]
or ah, 0Ch
mov word ptr [esp + 034h], ax
fldcw word ptr [esp + 034h]
fistp dword ptr [esp + 8]
fldcw word ptr [esp + 03Ch]
mov eax, dword ptr [esp + 8]
fld qword ptr [esp + 04Ch]
fmul qword ptr ds:[unk_8830b8]
mov ecx, eax
mov edx, eax
shr ecx, 018h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 044h]
mov byte ptr [esp + 014h], cl
mov ecx, eax
shr edx, 010h
shr ecx, 8
mov byte ptr [esp + 015h], dl
mov byte ptr [esp + 016h], cl
mov byte ptr [esp + 017h], al
fnstcw word ptr [esp + 03Ch]
fld dword ptr [esp + 044h]
mov ax, word ptr [esp + 03Ch]
or ah, 0Ch
mov word ptr [esp + 034h], ax
fldcw word ptr [esp + 034h]
fistp dword ptr [esp + 04Ch]
fldcw word ptr [esp + 03Ch]
mov eax, dword ptr [esp + 04Ch]
fld qword ptr [esp + 054h]
fcomp qword ptr ds:[unk_859ef8]
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 018h], dl
mov edx, eax
mov byte ptr [esp + 01Bh], al
fnstsw ax
shr ecx, 010h
shr edx, 8
test ah, 5
mov byte ptr [esp + 019h], cl
mov byte ptr [esp + 01Ah], dl
jnp near ptr loc_7dc1f1
fld qword ptr [esp + 054h]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc1f1
fld qword ptr [esp + 05Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jnp near ptr loc_7dc1f1
fld qword ptr [esp + 05Ch]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc1f1
fld qword ptr [esp + 054h]
fadd qword ptr [esp + 05Ch]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc1f1
fld qword ptr [esp + 054h]
fmul qword ptr ds:[unk_8830b8]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 044h]
fnstcw word ptr [esp + 03Ch]
fld dword ptr [esp + 044h]
mov ax, word ptr [esp + 03Ch]
or ah, 0Ch
mov word ptr [esp + 034h], ax
fldcw word ptr [esp + 034h]
fistp dword ptr [esp + 04Ch]
fldcw word ptr [esp + 03Ch]
mov eax, dword ptr [esp + 04Ch]
fld qword ptr [esp + 05Ch]
fmul qword ptr ds:[unk_8830b8]
mov ecx, eax
mov edx, eax
shr ecx, 018h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 044h]
mov byte ptr [esp + 01Ch], cl
mov ecx, eax
shr edx, 010h
shr ecx, 8
mov byte ptr [esp + 01Dh], dl
mov byte ptr [esp + 01Eh], cl
mov byte ptr [esp + 01Fh], al
fnstcw word ptr [esp + 03Ch]
fld dword ptr [esp + 044h]
mov ax, word ptr [esp + 03Ch]
or ah, 0Ch
mov word ptr [esp + 034h], ax
fldcw word ptr [esp + 034h]
fistp dword ptr [esp + 04Ch]
fldcw word ptr [esp + 03Ch]
mov eax, dword ptr [esp + 04Ch]
fld qword ptr [esp + 064h]
fcomp qword ptr ds:[unk_859ef8]
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 020h], dl
mov edx, eax
mov byte ptr [esp + 023h], al
fnstsw ax
shr ecx, 010h
shr edx, 8
test ah, 5
mov byte ptr [esp + 021h], cl
mov byte ptr [esp + 022h], dl
jnp near ptr loc_7dc1db
fld qword ptr [esp + 064h]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc1db
fld qword ptr [esp + 06Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jnp near ptr loc_7dc1db
fld qword ptr [esp + 06Ch]
fcomp qword ptr ds:[unk_883268]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc1db
fld qword ptr [esp + 064h]
fadd qword ptr [esp + 06Ch]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
and eax, 04100h
je near ptr loc_7dc1db
fld qword ptr [esp + 064h]
fmul qword ptr ds:[unk_8830b8]
push esi
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 048h]
fnstcw word ptr [esp + 040h]
fld dword ptr [esp + 048h]
mov ax, word ptr [esp + 040h]
or ah, 0Ch
mov word ptr [esp + 038h], ax
fldcw word ptr [esp + 038h]
fistp dword ptr [esp + 050h]
fldcw word ptr [esp + 040h]
mov eax, dword ptr [esp + 050h]
fld qword ptr [esp + 070h]
fmul qword ptr ds:[unk_8830b8]
mov ecx, eax
mov edx, eax
shr ecx, 018h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 048h]
mov byte ptr [esp + 028h], cl
mov ecx, eax
shr edx, 010h
shr ecx, 8
mov byte ptr [esp + 029h], dl
mov byte ptr [esp + 02Ah], cl
mov byte ptr [esp + 02Bh], al
fnstcw word ptr [esp + 040h]
fld dword ptr [esp + 048h]
mov ax, word ptr [esp + 040h]
or ah, 0Ch
mov word ptr [esp + 038h], ax
fldcw word ptr [esp + 038h]
fistp dword ptr [esp + 050h]
fldcw word ptr [esp + 040h]
mov eax, dword ptr [esp + 050h]
mov esi, dword ptr [esp + 034h]
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 02Ch], dl
mov edx, eax
mov byte ptr [esp + 02Fh], al
xor al, al
mov byte ptr [esp + 038h], al
mov byte ptr [esp + 039h], al
mov byte ptr [esp + 03Ah], al
lea eax, [esp + 038h]
push 4
push eax
shr ecx, 010h
shr edx, 8
push esi
mov byte ptr [esp + 039h], cl
mov byte ptr [esp + 03Ah], dl
mov byte ptr [esp + 047h], 020h
call near ptr sub_7d2be0
push 4
push offset aChrm
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aChrm
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 038h]
push 020h
push ecx
push esi
call near ptr sub_7d2e30
lea edx, [esp + 044h]
push 020h
push edx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov ecx, eax
mov edx, eax
shr ecx, 018h
mov byte ptr [esp + 034h], cl
mov ecx, eax
shr edx, 010h
mov byte ptr [esp + 035h], dl
lea edx, [esp + 034h]
shr ecx, 8
push 4
mov byte ptr [esp + 03Ah], cl
mov byte ptr [esp + 03Bh], al
push edx
push esi
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
add esp, 02Ch
ret
loc_7dc1db:
mov eax, dword ptr [esp + 030h]
push offset aInvalidChrmBlu
push eax
call near ptr sub_7d3510
add esp, 8
add esp, 02Ch
ret
loc_7dc1f1:
mov ecx, dword ptr [esp + 030h]
push offset aInvalidChrmGre
push ecx
call near ptr sub_7d3510
add esp, 8
add esp, 02Ch
ret
loc_7dc207:
mov edx, dword ptr [esp + 030h]
push offset aInvalidChrmRed
push edx
call near ptr sub_7d3510
add esp, 8
add esp, 02Ch
ret
loc_7dc21d:
mov eax, dword ptr [esp + 030h]
push offset aInvalidChrmWhi
push eax
call near ptr sub_7d3510
add esp, 8
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
