.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_4d08d0:near
extern sub_4d1610:near
extern sub_4d1db0:near
extern unk_b4ea0c:byte
public sub_4d2e40
public loc_4d2e6c
public loc_4d2ec8
public loc_4d2ee8
public loc_4d2ef2
public loc_4d2ef5
public loc_4d2f60
public loc_4d2fc1
public loc_4d2fed
public loc_4d2ff1
public loc_4d302e
public loc_4d3098
.text segment byte public use32 'CODE'
sub_4d2e40:
sub esp, 03Ch
push ebp
mov ebp, dword ptr [esp + 044h]
test byte ptr [ebp], 8
je short loc_4d2e6c
mov eax, dword ptr ds:[unk_b4ea0c]
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_4d2e6c
mov eax, dword ptr [esp + 048h]
push ebp
call near ptr sub_4d1db0
add esp, 4
pop ebp
add esp, 03Ch
ret
loc_4d2e6c:
push esi
mov esi, dword ptr [esp + 04Ch]
cmp dword ptr [esi], 0
push edi
mov edi, dword ptr [ebp + 010h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 0Ch], 0
je short loc_4d2ef2
mov eax, dword ptr [esi + 4]
lea ecx, [esi + 4]
loc_4d2ec8:
mov edx, dword ptr [eax + 010h]
test edx, edx
je short loc_4d2ee8
mov eax, dword ptr [eax + 014h]
mov dl, byte ptr [eax + 02Eh]
shr dl, 4
test dl, 1
je short loc_4d2ee8
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
loc_4d2ee8:
mov eax, dword ptr [ecx + 4]
add ecx, 4
test eax, eax
jne short loc_4d2ec8
loc_4d2ef2:
add esi, 4
loc_4d2ef5:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je near ptr loc_4d2ff1
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 010h]
lea eax, [esp + 03Ch]
lea edx, [esp + 030h]
fstp dword ptr [esp]
push eax
push edx
call near ptr sub_4d08d0
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 010h]
mov dl, byte ptr [eax + 4]
shr dl, 1
test dl, 1
je short loc_4d2f60
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [ecx + 014h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
loc_4d2f60:
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4d2fc1
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 044h]
jmp short loc_4d2fed
loc_4d2fc1:
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 028h]
loc_4d2fed:
fstp dword ptr [esp + 028h]
loc_4d2ff1:
add ecx, 018h
mov dword ptr [esi], ecx
mov eax, dword ptr [esi + 4]
add esi, 4
test eax, eax
jne near ptr loc_4d2ef5
test byte ptr [ebp], 2
jne short loc_4d302e
lea ecx, [esp + 01Ch]
call near ptr sub_4d1610
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edi], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], eax
mov dword ptr [edi + 0Ch], ecx
loc_4d302e:
test byte ptr [ebp], 4
jne short loc_4d3098
fld dword ptr [esp + 010h]
lea eax, [edi + 010h]
fmul dword ptr [esp + 04Ch]
mov edx, eax
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
mov dword ptr [edx], ecx
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 020h]
fmul dword ptr [esp + 04Ch]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 024h]
fld dword ptr ds:[fOne]
mov ecx, dword ptr [esp + 024h]
fsub dword ptr [esp + 04Ch]
mov dword ptr [edx + 8], ecx
fld st(0)
fmul dword ptr [ebp + 4]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [ebp + 8]
fadd dword ptr [edi + 014h]
fstp dword ptr [edi + 014h]
fmul dword ptr [ebp + 0Ch]
fadd dword ptr [edi + 018h]
fstp dword ptr [edi + 018h]
loc_4d3098:
pop edi
pop esi
pop ebp
add esp, 03Ch
ret
db 090h
.text ends
end
