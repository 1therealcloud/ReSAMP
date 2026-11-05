.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale:near
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _vectorOpPlus:near
extern sub_5e0820:near
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_858cc4:byte
public sub_6479b0
public loc_6479d0
public loc_6479e7
public loc_6479ee
public loc_647a11
public loc_647a18
public loc_647a77
public loc_647ad6
public loc_647b54
public loc_647bd2
public loc_647be6
public loc_647be9
public loc_647c42
public loc_647c4e
public loc_647c51
public loc_647caa
public loc_647cb7
public loc_647cc3
public loc_647cc6
public loc_647ce6
public loc_647cf5
public loc_647cff
.text segment byte public use32 'CODE'
sub_6479b0:
sub esp, 0Ch
push ebx
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 020h]
test edi, edi
jne short loc_6479d0
mov edi, dword ptr [esi + 058Ch]
test edi, edi
je near ptr loc_647cff
loc_6479d0:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6479e7
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
fstp dword ptr [esp + 020h]
jmp short loc_6479ee
loc_6479e7:
mov eax, dword ptr [edi + 010h]
mov dword ptr [esp + 020h], eax
loc_6479ee:
mov ecx, dword ptr [esp + 020h]
mov edx, ecx
mov dword ptr [esi + 055Ch], ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov dword ptr [esi + 0558h], edx
je short loc_647a11
mov eax, edx
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_647a18
loc_647a11:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + 010h], ecx
loc_647a18:
cmp dword ptr [edi + 0590h], 5
jne near ptr loc_647bd2
mov edx, dword ptr [edi + 0384h]
mov eax, dword ptr [edx + 0CCh]
test ah, 4
je short loc_647a77
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 020h]
add eax, 020h
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
fmul dword ptr ds:[unk_858b8c]
add eax, 030h
fstp dword ptr [esp + 014h]
fxch st(1)
fadd dword ptr [eax]
fstp dword ptr [eax]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_647a77:
mov eax, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [eax + 034h]
test al, al
je near ptr loc_647b54
test byte ptr [edi + 042Bh], 040h
mov eax, dword ptr [esi + 014h]
mov ecx, esi
push 0
je short loc_647ad6
fld dword ptr [eax + 038h]
fsub dword ptr ds:[unk_858c24]
fstp dword ptr [eax + 038h]
mov edx, dword ptr [esi]
call dword ptr [edx + 034h]
test al, al
je near ptr loc_647cff
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 038h]
push 1
fadd dword ptr ds:[unk_858c24]
push edi
mov ecx, esi
fstp dword ptr [eax + 038h]
mov eax, dword ptr [esp + 02Ch]
push eax
call near ptr sub_5e0820
pop edi
pop esi
pop ebx
add esp, 0Ch
ret
loc_647ad6:
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858c24]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[unk_858c24]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 030h]
fsub st(0), st(2)
fstp dword ptr [eax + 030h]
fld dword ptr [eax + 034h]
fsub st(0), st(1)
fstp dword ptr [eax + 034h]
fstp st(0)
fstp st(0)
fld dword ptr [eax + 038h]
fsub dword ptr [esp + 018h]
fstp dword ptr [eax + 038h]
mov edx, dword ptr [esi]
call dword ptr [edx + 034h]
test al, al
je short loc_647b54
mov ebx, dword ptr [esi + 014h]
lea eax, [ebx + 010h]
push eax
lea ecx, [esp + 010h]
push 03E99999Ah
push ecx
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea ecx, [ebx + 030h]
call near ptr _vectorOpPlus
mov edx, dword ptr [esp + 024h]
push 1
push edi
push edx
mov ecx, esi
call near ptr sub_5e0820
pop edi
pop esi
pop ebx
add esp, 0Ch
ret
loc_647b54:
fld dword ptr [edi + 044h]
lea eax, [esi + 044h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
fld dword ptr [edi + 048h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esp + 010h]
fld dword ptr [edi + 04Ch]
mov edx, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c20]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi + 046Ch]
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], ecx
fld dword ptr [esi + 04Ch]
fsub dword ptr ds:[unk_858b1c]
mov ecx, dword ptr [esi + 0568h]
lea eax, [esi + 0568h]
or edx, 1
test ecx, ecx
fstp dword ptr [esi + 04Ch]
mov dword ptr [esi + 046Ch], edx
jne near ptr loc_647cff
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop edi
pop esi
pop ebx
add esp, 0Ch
ret
loc_647bd2:
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edi
mov eax, dword ptr [esi + 014h]
xor bl, bl
test eax, eax
je short loc_647be6
add eax, 030h
jmp short loc_647be9
loc_647be6:
lea eax, [esi + 4]
loc_647be9:
fld dword ptr [eax + 4]
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 1
push 1
push edi
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 8]
push 03ECCCCCDh
fsub dword ptr ds:[unk_858cc4]
sub esp, 0Ch
mov ecx, edx
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esp + 03Ch]
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je short loc_647c42
cmp eax, dword ptr [edi + 0FCh]
je short loc_647c42
mov bl, 1
loc_647c42:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_647c4e
add eax, 030h
jmp short loc_647c51
loc_647c4e:
lea eax, [esi + 4]
loc_647c51:
fld dword ptr [eax + 4]
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 1
push 1
push edi
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 8]
push 03ECCCCCDh
fadd dword ptr ds:[unk_858cc4]
sub esp, 0Ch
mov ecx, edx
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esp + 03Ch]
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je short loc_647caa
cmp eax, dword ptr [edi + 0FCh]
je short loc_647caa
mov bl, 1
loc_647caa:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_647cb7
lea ecx, [esi + 4]
loc_647cb7:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_647cc3
add eax, 030h
jmp short loc_647cc6
loc_647cc3:
lea eax, [edi + 4]
loc_647cc6:
push 0
push 0
push 0
push 1
push 0
push 0
push 1
push ecx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_647ce6
test bl, bl
je short loc_647cf5
loc_647ce6:
mov edx, dword ptr [esp + 024h]
push 1
push edi
push edx
mov ecx, esi
call near ptr sub_5e0820
loc_647cf5:
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
loc_647cff:
pop edi
pop esi
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
