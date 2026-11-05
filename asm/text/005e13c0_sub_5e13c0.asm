.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _ZN7CEntity11GetColModelEv:near
extern __ftol2:near
extern sub_616920:near
extern unk_858b8c:byte
extern unk_859028:byte
public sub_5e13c0
public loc_5e13e9
public loc_5e13ff
public loc_5e1402
public loc_5e1415
public loc_5e1421
public loc_5e1424
public loc_5e1435
public loc_5e1489
public loc_5e148c
public loc_5e152b
public loc_5e1564
public loc_5e15ac
public loc_5e15d8
public loc_5e15f7
public loc_5e1645
.text segment byte public use32 'CODE'
sub_5e13c0:
sub esp, 038h
push ebx
push ebp
mov eax, 03E7h
push esi
mov esi, ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 014h]
xor bl, bl
test eax, eax
push edi
mov byte ptr [esp + 013h], bl
lea ecx, [eax + 030h]
jne short loc_5e13e9
lea ecx, [esi + 4]
loc_5e13e9:
test eax, eax
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_859028]
fstp dword ptr [esp + 028h]
je short loc_5e13ff
add eax, 030h
jmp short loc_5e1402
loc_5e13ff:
lea eax, [esi + 4]
loc_5e1402:
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], 0Fh
mov edi, dword ptr [esp + 020h]
mov dword ptr [esp + 02Ch], eax
loc_5e1415:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e1421
add eax, 030h
jmp short loc_5e1424
loc_5e1421:
lea eax, [esi + 4]
loc_5e1424:
fld dword ptr [eax]
mov ebp, 0Fh
fsub dword ptr ds:[unk_859028]
fstp dword ptr [esp + 024h]
loc_5e1435:
lea ecx, [esp + 024h]
push ecx
call near ptr sub_616920
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 02Ch]
add esp, 4
push 0
push 0
push 1
push 0
push 0
push 1
push esi
push 03F19999Ah
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
jne near ptr loc_5e1564
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e1489
add eax, 030h
jmp short loc_5e148c
loc_5e1489:
lea eax, [esi + 4]
loc_5e148c:
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fsub dword ptr [eax]
push 0
fld dword ptr [esp + 02Ch]
push 0
fsub dword ptr [eax + 4]
push 0
fld dword ptr [esp + 038h]
push 0
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 038h]
fld st(0)
push 1
fmul st(0), st(1)
push 0
fld st(2)
push esi
fmul st(0), st(3)
push 03F19999Ah
sub esp, 0Ch
mov ecx, esp
faddp st(1), st(0)
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 058h]
fld st(3)
fmul st(0), st(4)
mov dword ptr [ecx + 4], eax
faddp st(1), st(0)
mov dword ptr [ecx + 8], edx
fstp dword ptr [esp + 040h]
fstp st(0)
fstp st(0)
fstp st(0)
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
mov edi, eax
add esp, 02Ch
test edi, edi
jne short loc_5e152b
fild dword ptr [esp + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_5e1564
fld dword ptr [esp + 014h]
call near ptr __ftol2
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 038h], edx
mov bl, 1
jmp short loc_5e1564
loc_5e152b:
fild dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_5e1564
fld dword ptr [esp + 014h]
call near ptr __ftol2
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 03Ch], eax
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], edx
mov byte ptr [esp + 013h], 1
loc_5e1564:
dec ebp
fld dword ptr [esp + 024h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
jne near ptr loc_5e1435
fld dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
fadd dword ptr ds:[unk_858b8c]
dec eax
mov dword ptr [esp + 020h], eax
fstp dword ptr [esp + 028h]
jne near ptr loc_5e1415
test bl, bl
jne short loc_5e15ac
mov al, byte ptr [esp + 013h]
test al, al
jne short loc_5e15f7
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_5e15ac:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e15d8
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 038h], edx
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_5e15d8:
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_5e15f7:
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 044h]
add eax, 0Ch
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 038h], eax
fadd dword ptr [esp + 038h]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], edx
je short loc_5e1645
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 040h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_5e1645:
mov eax, dword ptr [esp + 040h]
fstp dword ptr [esi + 0Ch]
mov edx, dword ptr [esp + 03Ch]
pop edi
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], edx
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 038h
ret
.text ends
end
