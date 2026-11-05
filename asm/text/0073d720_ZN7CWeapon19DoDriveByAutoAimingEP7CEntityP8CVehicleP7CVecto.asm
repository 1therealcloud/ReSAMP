.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision10DistToLineEPK7CVectorS2_S2_:near
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern fZero:byte
extern sub_6d3e00:near
extern unk_858b8c:byte
extern unk_858c80:byte
extern unk_858fa0:byte
extern unk_858fcc:byte
extern unk_8595ec:byte
public _ZN7CWeapon19DoDriveByAutoAimingEP7CEntityP8CVehicleP7CVectorS5_b
public loc_73d7ce
public loc_73d800
public loc_73d847
public loc_73d84e
public loc_73d85a
public loc_73d85d
public loc_73d88b
public loc_73d88e
public loc_73d89c
public loc_73d89f
public loc_73d8d4
public loc_73d8e0
public loc_73d8ea
public loc_73d8f8
public loc_73d8fb
public loc_73d938
public loc_73d941
public loc_73d94b
public loc_73d957
public loc_73d95a
public loc_73d982
public loc_73d984
public loc_73d990
public loc_73d993
public loc_73d9f2
public loc_73d9f4
public loc_73da0d
public loc_73da33
public loc_73da3b
public loc_73da8c
public loc_73da8f
public loc_73dac3
public loc_73dac6
public loc_73db2f
.text segment byte public use32 'CODE'
_ZN7CWeapon19DoDriveByAutoAimingEP7CEntityP8CVehicleP7CVectorS5_b:
sub esp, 0B0h
push ebx
push ebp
mov ebp, dword ptr [esp + 0C8h]
fld dword ptr [ebp]
push esi
mov esi, dword ptr [esp + 0C8h]
fsub dword ptr [esi]
mov eax, dword ptr [esp + 0C0h]
fld dword ptr [ebp + 4]
xor ebx, ebx
cmp eax, ebx
fsub dword ptr [esi + 4]
fld dword ptr [ebp + 8]
mov dword ptr [esp + 010h], ebx
fsub dword ptr [esi + 8]
mov dword ptr [esp + 024h], ebx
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
fstp dword ptr [esp + 0Ch]
je near ptr loc_73db2f
push edi
mov edi, dword ptr [esp + 010h]
push ebx
push ebx
push 1
push ebx
push ebx
lea eax, [esp + 054h]
push eax
push 010h
lea ecx, [esp + 030h]
push ecx
push 1
push edi
push esi
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
mov al, byte ptr [esp + 0100h]
add esp, 02Ch
test al, al
je short loc_73d7ce
movsx edx, word ptr [esp + 014h]
push ebx
push ebx
push ebx
push 1
push ebx
lea eax, [esp + edx*4 + 054h]
push eax
push 010h
lea ecx, [esp + 044h]
push ecx
push 1
push edi
push esi
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
loc_73d7ce:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 014h]
add eax, edx
cmp ax, bx
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 010h], 0461C4000h
mov dword ptr [esp + 018h], ebx
jle near ptr loc_73da0d
lea ebx, [esp + 040h]
jmp short loc_73d800
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_73d800:
mov eax, dword ptr [ebx]
cmp dword ptr [esp + 0C4h], eax
je near ptr loc_73d9f4
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_73d847
mov ecx, dword ptr [eax + 0530h]
cmp ecx, 036h
je near ptr loc_73d9f4
cmp ecx, 037h
je near ptr loc_73d9f4
mov edi, dword ptr [esp + 0C8h]
cmp dword ptr [eax + 0FCh], edi
je near ptr loc_73d9f4
jmp short loc_73d84e
loc_73d847:
mov edi, dword ptr [esp + 0C8h]
loc_73d84e:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_73d85a
lea eax, [ecx + 030h]
jmp short loc_73d85d
loc_73d85a:
add eax, 4
loc_73d85d:
push eax
push ebp
push esi
call near ptr _ZN10CCollision10DistToLineEPK7CVectorS2_S2_
mov eax, dword ptr [edi + 0594h]
add esp, 0Ch
cmp eax, 4
je short loc_73d8d4
cmp eax, 3
je short loc_73d8d4
mov edx, dword ptr [esp + 0C4h]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_73d88b
lea edx, [eax + 030h]
jmp short loc_73d88e
loc_73d88b:
add edx, 4
loc_73d88e:
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_73d89c
add eax, 030h
jmp short loc_73d89f
loc_73d89c:
lea eax, [ecx + 4]
loc_73d89f:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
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
fmul dword ptr ds:[unk_858fcc]
faddp st(1), st(0)
jmp near ptr loc_73d984
loc_73d8d4:
mov edi, dword ptr [edi + 014h]
test edi, edi
je short loc_73d8e0
lea edx, [edi + 030h]
jmp short loc_73d8ea
loc_73d8e0:
mov edx, dword ptr [esp + 0C8h]
add edx, 4
loc_73d8ea:
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_73d8f8
add eax, 030h
jmp short loc_73d8fb
loc_73d8f8:
lea eax, [ecx + 4]
loc_73d8fb:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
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
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp short loc_73d938
fld dword ptr ds:[unk_858c80]
jmp short loc_73d982
loc_73d938:
test edi, edi
je short loc_73d941
lea edx, [edi + 030h]
jmp short loc_73d94b
loc_73d941:
mov edx, dword ptr [esp + 0C8h]
add edx, 4
loc_73d94b:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_73d957
add eax, 030h
jmp short loc_73d95a
loc_73d957:
lea eax, [ecx + 4]
loc_73d95a:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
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
loc_73d982:
fdivp st(1), st(0)
loc_73d984:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_73d990
add eax, 030h
jmp short loc_73d993
loc_73d990:
lea eax, [ecx + 4]
loc_73d993:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld dword ptr [ebp]
fsub dword ptr [esi]
fld dword ptr [ebp + 4]
fsub dword ptr [esi + 4]
fld dword ptr [ebp + 8]
fsub dword ptr [esi + 8]
fst dword ptr [esp + 024h]
fmul st(0), st(3)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_73d9f2
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_73d9f2
mov edx, dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 030h], edx
jmp short loc_73d9f4
loc_73d9f2:
fstp st(0)
loc_73d9f4:
mov eax, dword ptr [esp + 018h]
inc eax
add ebx, 4
cmp ax, word ptr [esp + 02Ch]
mov dword ptr [esp + 018h], eax
jl near ptr loc_73d800
xor ebx, ebx
loc_73da0d:
mov ecx, dword ptr [esp + 0C8h]
call near ptr sub_6d3e00
fcom dword ptr ds:[unk_858b8c]
pop edi
fnstsw ax
test ah, 041h
jne short loc_73da33
fmul dword ptr ds:[unk_8595ec]
fptan
fstp st(0)
jmp short loc_73da3b
loc_73da33:
fstp st(0)
fld dword ptr ds:[unk_858fa0]
loc_73da3b:
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_73db2f
fld dword ptr [esi]
movsx eax, word ptr [esp + 02Ch]
fsub dword ptr [ebp]
mov eax, dword ptr [esp + eax*4 + 03Ch]
fld dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
fsub dword ptr [ebp + 4]
fld dword ptr [esi + 8]
fsub dword ptr [ebp + 8]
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
je short loc_73da8c
add ecx, 030h
jmp short loc_73da8f
loc_73da8c:
lea ecx, [eax + 4]
loc_73da8f:
fld dword ptr [esi]
fsub dword ptr [ecx]
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [esi + 8]
fsub dword ptr [ecx + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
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
je short loc_73dac3
lea eax, [ecx + 030h]
jmp short loc_73dac6
loc_73dac3:
add eax, 4
loc_73dac6:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fstp dword ptr [esp + 020h]
fxch st(3)
fdiv st(0), st(2)
fstp dword ptr [esp + 0Ch]
fld st(0)
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 030h]
fxch st(2)
fmul dword ptr [esp + 0Ch]
fxch st(2)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fadd dword ptr [esi]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fxch st(1)
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fadd dword ptr [esi + 8]
mov dword ptr [ebp], ecx
mov dword ptr [ebp + 4], edx
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [ebp + 8], eax
loc_73db2f:
pop esi
pop ebp
pop ebx
add esp, 0B0h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
