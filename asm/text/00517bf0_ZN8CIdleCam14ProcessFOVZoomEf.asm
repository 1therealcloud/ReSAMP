.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_859000:byte
extern unk_859070:byte
extern unk_8595ec:byte
extern unk_85a994:byte
public _ZN8CIdleCam14ProcessFOVZoomEf
public loc_517c0c
public loc_517c86
public loc_517ca6
public loc_517cb2
public loc_517d3c
public loc_517d4f
public loc_517d6f
public loc_517d81
public loc_517d93
public loc_517d94
public loc_517da6
public loc_517dcc
public loc_517de3
public loc_517e0a
public loc_517e2e
public loc_517e68
public loc_517e71
public loc_517e74
public loc_517e77
public loc_517e90
.text segment byte public use32 'CODE'
_ZN8CIdleCam14ProcessFOVZoomEf:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 014h
test eax, eax
push ebx
push esi
mov esi, ecx
jge short loc_517c0c
fadd dword ptr ds:[unk_858c54]
loc_517c0c:
mov ecx, dword ptr [esi + 068h]
fstp dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [esi]
xor bl, bl
test ecx, ecx
je near ptr loc_517cb2
lea edx, [esp + 010h]
push edx
push ecx
mov ecx, esi
call near ptr _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector
mov eax, dword ptr [esi + 098h]
fld dword ptr [eax + 019Ch]
add eax, 019Ch
fsub dword ptr [esp + 010h]
mov ecx, dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld dword ptr [eax + 8]
mov al, byte ptr [ecx + 036h]
fsub dword ptr [esp + 018h]
and al, 7
cmp al, 3
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
jne short loc_517ca6
mov eax, dword ptr [ecx + 0598h]
cmp eax, 016h
je short loc_517c86
cmp eax, 5
jne short loc_517ca6
loc_517c86:
fld dword ptr [esp + 0Ch]
mov bl, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fcom dword ptr ds:[unk_859000]
fnstsw ax
test ah, 5
jp short loc_517ca6
mov byte ptr [esi + 078h], bl
loc_517ca6:
fcomp dword ptr [esi + 048h]
fnstsw ax
test ah, 041h
jne short loc_517cb2
mov bl, 1
loc_517cb2:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne near ptr loc_517d94
test bl, bl
push ebp
mov ebp, dword ptr [esi + 058h]
je near ptr loc_517d6f
fld dword ptr [esp + 0Ch]
fsub dword ptr [esi + 080h]
fcomp dword ptr [esi + 07Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_517d93
test ecx, ecx
mov al, 1
je short loc_517d3c
push edi
mov edi, dword ptr ds:[_ZN6CWorld13pIgnoreEntityE]
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ecx
mov edx, dword ptr [esi]
lea ecx, [esp + 018h]
push ecx
push edx
mov ecx, esi
call near ptr _ZN8CIdleCam25GetLookAtPositionOnTargetEP7CEntityP7CVector
mov ecx, dword ptr [esi + 098h]
push 1
push 0
push 0
push 1
push 0
push 0
push 1
lea eax, [esp + 034h]
push eax
add ecx, 019Ch
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edi
pop edi
loc_517d3c:
cmp dword ptr [esi + 054h], 0Ah
jle short loc_517d4f
cmp dword ptr [esi + 058h], 2
jne short loc_517d4f
mov dword ptr [esi + 058h], 1
loc_517d4f:
cmp dword ptr [esi + 058h], 3
jne short loc_517d93
mov cl, byte ptr [esi + 079h]
test cl, cl
jne short loc_517d93
test al, al
je short loc_517d93
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 058h], 0
test ebp, ebp
jmp short loc_517d81
loc_517d6f:
cmp ebp, 2
jne short loc_517d93
mov edx, dword ptr [esi + 06Ch]
mov dword ptr [esi + 058h], 1
cmp ebp, 1
loc_517d81:
mov dword ptr [esi + 060h], edx
je short loc_517d93
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 070h]
mov dword ptr [esi + 064h], eax
mov dword ptr [esi + 05Ch], ecx
loc_517d93:
pop ebp
loc_517d94:
mov eax, dword ptr [esi + 058h]
cmp eax, 2
jne short loc_517da6
mov edx, dword ptr [esp + 8]
mov dword ptr [esi + 080h], edx
loc_517da6:
mov cl, byte ptr [esi + 078h]
test cl, cl
je short loc_517dcc
cmp eax, 2
jne short loc_517dcc
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 070h]
mov edx, dword ptr [esi + 06Ch]
mov dword ptr [esi + 064h], eax
mov dword ptr [esi + 05Ch], ecx
mov dword ptr [esi + 058h], 1
mov dword ptr [esi + 060h], edx
loc_517dcc:
mov eax, dword ptr [esi + 058h]
cmp eax, 3
mov byte ptr [esi + 078h], 0
db 0Fh,087h,09Bh,00h,00h,00h ; ja 0x517e77
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x517e90]
dd offset loc_517e90
loc_517de3:
fld dword ptr [esi + 070h]
fsub dword ptr [esp + 0Ch]
fabs
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_517e2e
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 058h], 2
mov byte ptr [esi + 079h], 1
jmp short loc_517e74
loc_517e0a:
fld dword ptr [esi + 070h]
fsub dword ptr [esi + 06Ch]
fabs
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_517e2e
mov ecx, dword ptr [esi + 06Ch]
mov dword ptr [esi + 058h], 3
mov dword ptr [esi + 070h], ecx
jmp short loc_517e77
loc_517e2e:
fld dword ptr [esp + 8]
fsub dword ptr [esi + 064h]
fdiv dword ptr [esi + 074h]
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 060h]
fsub dword ptr [esi + 05Ch]
fmulp st(1), st(0)
fadd dword ptr [esi + 05Ch]
fstp dword ptr [esi + 070h]
jmp short loc_517e77
loc_517e68:
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 070h], edx
jmp short loc_517e77
loc_517e71:
mov eax, dword ptr [esi + 06Ch]
loc_517e74:
mov dword ptr [esi + 070h], eax
loc_517e77:
mov ecx, dword ptr [esi + 098h]
mov edx, dword ptr [esi + 070h]
pop esi
mov dword ptr [ecx + 0B4h], edx
pop ebx
add esp, 014h
ret 4
mov edi, edi
loc_517e90:
dd offset loc_517de3
dd offset loc_517e0a
dd offset loc_517e68
dd offset loc_517e71
.text ends
end
