.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern _Pi:byte
extern _ZN4CPed19SetPedPositionInCarEv:near
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern fOne:byte
extern fZero:byte
extern sub_5e0820:near
extern unk_858b8c:byte
extern unk_858c98:byte
extern unk_858cc8:byte
public sub_4b4ac0
public loc_4b4af2
public loc_4b4b1a
public loc_4b4b1d
public loc_4b4b31
public loc_4b4b41
public loc_4b4b44
public loc_4b4b6d
public loc_4b4b74
public loc_4b4bdd
public loc_4b4c16
public loc_4b4c27
public loc_4b4c48
public loc_4b4c4d
public loc_4b4c6b
public loc_4b4c6e
public loc_4b4c9f
public loc_4b4cae
public loc_4b4cb1
public loc_4b4cfa
public loc_4b4d09
public loc_4b4d0c
public loc_4b4d27
public loc_4b4d38
public loc_4b4d60
public loc_4b4d6f
public loc_4b4d72
public loc_4b4d8d
public loc_4b4db1
public loc_4b4dc6
public loc_4b4dee
public loc_4b4dfd
public loc_4b4e00
public loc_4b4e17
public loc_4b4e34
public loc_4b4e3d
public loc_4b4e63
public loc_4b4e6e
.text segment byte public use32 'CODE'
sub_4b4ac0:
sub esp, 01Ch
push ebx
push esi
mov esi, dword ptr [esp + 028h]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 038h]
mov ecx, dword ptr [eax + 0590h]
xor ebx, ebx
cmp ecx, 9
jne short loc_4b4af2
mov dword ptr [eax + 0648h], ebx
mov eax, dword ptr [edi + 038h]
mov ecx, esi
mov byte ptr [eax + 05C8h], bl
call near ptr _ZN4CPed19SetPedPositionInCarEv
loc_4b4af2:
mov ecx, dword ptr [edi + 038h]
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
mov eax, edx
jp short loc_4b4b31
cmp eax, ebx
je short loc_4b4b1a
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_4b4b1d
loc_4b4b1a:
fld dword ptr [ecx + 010h]
loc_4b4b1d:
fadd dword ptr ds:[_Pi]
push ecx
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 4
jmp short loc_4b4b44
loc_4b4b31:
cmp eax, ebx
je short loc_4b4b41
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_4b4b44
loc_4b4b41:
fld dword ptr [ecx + 010h]
loc_4b4b44:
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [esi + 055Ch]
cmp ecx, ebx
fld dword ptr [esi + 055Ch]
fst dword ptr [esi + 0558h]
fstp dword ptr [esp + 02Ch]
je short loc_4b4b6d
mov eax, dword ptr [esp + 02Ch]
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_4b4b74
loc_4b4b6d:
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 010h], ecx
loc_4b4b74:
mov ecx, dword ptr [edi + 038h]
cmp dword ptr [ecx + 0590h], 9
jne near ptr loc_4b4c27
test byte ptr [edi + 035h], 1
jne near ptr loc_4b4c27
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + 014h]
fld dword ptr [ecx + 018h]
add ecx, 010h
cmp eax, ebx
fmul dword ptr [eax + 018h]
fld dword ptr [ecx + 4]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [ecx]
lea ecx, [eax + 030h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fabs
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858c98]
fld st(0)
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 014h]
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 018h]
jne short loc_4b4bdd
lea ecx, [esi + 4]
loc_4b4bdd:
cmp eax, ebx
fld dword ptr [ecx]
fsub dword ptr [esp + 010h]
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 8]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 02Ch]
je short loc_4b4c16
fstp dword ptr [eax + 030h]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 038h], edx
jmp short loc_4b4c27
loc_4b4c16:
mov eax, dword ptr [esp + 020h]
fstp dword ptr [esi + 4]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], ecx
loc_4b4c27:
fld dword ptr [esi + 0540h]
mov byte ptr [esp + 02Ch], 1
fcomp dword ptr ds:[fZero]
mov byte ptr [esp + 0Ch], bl
fnstsw ax
test ah, 041h
jnp short loc_4b4c48
cmp dword ptr [edi + 030h], ebx
je short loc_4b4c4d
loc_4b4c48:
mov byte ptr [esp + 0Ch], 1
loc_4b4c4d:
mov edx, dword ptr [edi + 038h]
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edx
mov eax, dword ptr [edi + 038h]
mov dword ptr [esi + 0128h], eax
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_4b4c6b
add eax, 030h
jmp short loc_4b4c6e
loc_4b4c6b:
lea eax, [esi + 4]
loc_4b4c6e:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esi]
push ebx
mov ecx, esi
mov dword ptr [esp + 01Ch], eax
call dword ptr [edx + 034h]
test al, al
jne near ptr loc_4b4d38
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
lea edx, [eax + 030h]
jne short loc_4b4c9f
lea edx, [esi + 4]
loc_4b4c9f:
mov eax, dword ptr [edi + 038h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4b4cae
lea eax, [ecx + 030h]
jmp short loc_4b4cb1
loc_4b4cae:
add eax, 4
loc_4b4cb1:
push ebx
push ebx
push ebx
push 1
push ebx
push ebx
push 1
push edx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_4b4d38
cmp byte ptr [edi + 036h], 031h
jne near ptr loc_4b4e3d
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 038h]
push ebx
fadd dword ptr ds:[unk_858b8c]
mov ecx, esi
fstp dword ptr [eax + 038h]
mov eax, dword ptr [esi]
call dword ptr [eax + 034h]
test al, al
jne short loc_4b4d27
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
lea edx, [eax + 030h]
jne short loc_4b4cfa
lea edx, [esi + 4]
loc_4b4cfa:
mov eax, dword ptr [edi + 038h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4b4d09
lea eax, [ecx + 030h]
jmp short loc_4b4d0c
loc_4b4d09:
add eax, 4
loc_4b4d0c:
push ebx
push ebx
push ebx
push 1
push ebx
push ebx
push 1
push edx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_4b4e3d
loc_4b4d27:
lea ecx, [esp + 010h]
push ecx
mov ecx, esi
call near ptr CPlaceable__SetPositionVector
jmp near ptr loc_4b4e3d
loc_4b4d38:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 038h]
push ebx
fadd dword ptr ds:[unk_858cc8]
mov ecx, esi
fstp dword ptr [eax + 038h]
mov edx, dword ptr [esi]
call dword ptr [edx + 034h]
test al, al
jne short loc_4b4d8d
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
lea edx, [eax + 030h]
jne short loc_4b4d60
lea edx, [esi + 4]
loc_4b4d60:
mov eax, dword ptr [edi + 038h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4b4d6f
lea eax, [ecx + 030h]
jmp short loc_4b4d72
loc_4b4d6f:
add eax, 4
loc_4b4d72:
push ebx
push ebx
push ebx
push 1
push ebx
push ebx
push 1
push edx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_4b4e34
loc_4b4d8d:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_4b4db1
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 038h], edx
jmp short loc_4b4dc6
loc_4b4db1:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
loc_4b4dc6:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 038h]
push ebx
fsub dword ptr ds:[unk_858cc8]
mov ecx, esi
fstp dword ptr [eax + 038h]
mov eax, dword ptr [esi]
call dword ptr [eax + 034h]
test al, al
jne short loc_4b4e17
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
lea edx, [eax + 030h]
jne short loc_4b4dee
lea edx, [esi + 4]
loc_4b4dee:
mov eax, dword ptr [edi + 038h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4b4dfd
lea eax, [ecx + 030h]
jmp short loc_4b4e00
loc_4b4dfd:
add eax, 4
loc_4b4e00:
push ebx
push ebx
push ebx
push 1
push ebx
push ebx
push 1
push edx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_4b4e34
loc_4b4e17:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [edi + 038h]
movsx eax, byte ptr [edi + 037h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr sub_5e0820
db 03Ah,0C3h ; cmp al, bl
mov byte ptr [esp + 02Ch], al
je short loc_4b4e6e
loc_4b4e34:
mov ecx, dword ptr [edi + 038h]
mov dword ptr [esi + 0128h], ecx
loc_4b4e3d:
mov ecx, dword ptr [esi + 0470h]
or ecx, 080000000h
lea edi, [esi + 0568h]
mov dword ptr [esi + 0470h], ecx
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_4b4e63
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], ebx
loc_4b4e63:
and dword ptr [esi + 046Ch], 0FFFFFFFCh
mov al, byte ptr [esp + 02Ch]
loc_4b4e6e:
pop edi
pop esi
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebx
pop ebx
add esp, 01Ch
ret 4
db 090h,090h,090h
.text ends
end
