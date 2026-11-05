.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern fOne:byte
extern sub_6bf230:near
extern sub_6e3d10:near
extern unk_c1cdc8:byte
public sub_64fc10
public loc_64fc3e
public loc_64fc48
public loc_64fc5c
public loc_64fc64
public loc_64fc68
public loc_64fc9c
public loc_64fca2
public loc_64fca6
public loc_64fcc2
public loc_64fcc4
public loc_64fce0
public loc_64fdb4
public loc_64fdc9
public loc_64fdd3
public loc_64fdef
public loc_64fdf9
public loc_64fe2b
public loc_64fe35
public loc_64fe6d
public loc_64fe92
public loc_64fe9e
public loc_64feba
public loc_64fec6
public loc_64fed1
public loc_64ff1a
public loc_64ff2b
public loc_64ff45
public loc_64ff71
public loc_64ff7d
public loc_64ffb3
public loc_64ffbf
public loc_650013
public loc_65008e
public loc_6500d1
public loc_6500ec
public loc_6500f8
public loc_650104
public loc_65011c
.text segment byte public use32 'CODE'
sub_64fc10:
sub esp, 03Ch
push ebx
push ebp
mov ebp, ecx
mov ecx, dword ptr [esp + 04Ch]
movsx eax, word ptr [ecx + 022h]
push esi
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test byte ptr [ecx + 0429h], 1
je short loc_64fc48
mov eax, dword ptr [ebp + 018h]
cmp eax, 0Bh
je short loc_64fc3e
cmp eax, 9
jne short loc_64fc48
loc_64fc3e:
mov dword ptr [esp + 058h], 0
jmp short loc_64fc5c
loc_64fc48:
fld dword ptr [esp + 058h]
mov edx, dword ptr [ecx + 0384h]
fmul dword ptr [edx + 0D4h]
fstp dword ptr [esp + 058h]
loc_64fc5c:
mov ebx, dword ptr [esp + 05Ch]
test ebx, ebx
jne short loc_64fc68
loc_64fc64:
xor esi, esi
jmp short loc_64fca6
loc_64fc68:
movsx eax, word ptr [ebx + 02Ch]
cmp eax, 017Bh
jg near ptr loc_64fdd3
cmp eax, 017Ah
jge near ptr loc_64fdc9
cmp eax, 0174h
jg near ptr loc_64fdb4
cmp eax, 015Fh
jge short loc_64fc64
cmp eax, 06Ch
jl short loc_64fca2
cmp eax, 06Dh
loc_64fc9c:
db 0Fh,08Eh,04Dh,01h,00h,00h ; jle 0x64fdef
loc_64fca2:
mov esi, dword ptr [esp + 054h]
loc_64fca6:
mov eax, esi
sub eax, 0
db 0Fh,084h,048h,01h,00h,00h ; je 0x64fdf9
sub eax, 3
db 0Fh,084h,03Fh,01h,00h,00h ; je 0x64fdf9
sub eax, 2
jne short loc_64fcc4
mov eax, dword ptr [ebp + 018h]
loc_64fcc2:
xor esi, esi
loc_64fcc4:
test ebx, ebx
db 0Fh,084h,069h,01h,00h,00h ; je 0x64fe35
mov ax, word ptr [ebx + 02Ch]
cmp ax, 0185h
je short loc_64fce0
cmp ax, 0186h
db 0Fh,085h,055h,01h,00h,00h ; jne 0x64fe35
loc_64fce0:
mov eax, dword ptr [ecx + 0384h]
movzx edx, byte ptr [eax + 0DEh]
imul edx, edx, 094h
mov edx, dword ptr [edx + unk_c1cdc8]
shr edx, 5
test dl, 1
db 0Fh,084h,030h,01h,00h,00h ; je 0x64fe35
push esi
lea ecx, [esp + 038h]
push ecx
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr sub_6e3d10
push esi
fld dword ptr ds:[fOne]
lea edx, [esp + 038h]
fsub dword ptr [ebx + 018h]
push edx
fld dword ptr [esp + 03Ch]
mov ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 044h]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
call near ptr sub_6e3d10
fld dword ptr [ebx + 018h]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fld dword ptr [esp + 038h]
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 03Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 048h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], eax
fstp st(0)
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 048h]
mov ebx, dword ptr [esp + 014h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 024h], ecx
db 0E9h,0B9h,00h,00h,00h ; jmp 0x64fe6d
loc_64fdb4:
cmp eax, 0175h
jl near ptr loc_64fca2
cmp eax, 0178h
jmp near ptr loc_64fc9c
loc_64fdc9:
mov esi, 5
jmp near ptr loc_64fca6
loc_64fdd3:
sub eax, 017Ch
cmp eax, 0Ah
ja near ptr loc_64fca2
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6500f8]
dd offset loc_6500f8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6500ec]
dd offset loc_6500ec
loc_64fdef:
mov esi, 3
db 0E9h,0ADh,0FEh,0FFh,0FFh ; jmp 0x64fca6
loc_64fdf9:
mov eax, dword ptr [ebp + 018h]
cmp eax, 0Ah
db 0Fh,084h,0BDh,0FEh,0FFh,0FFh ; je 0x64fcc2
cmp eax, 8
db 0Fh,084h,0B4h,0FEh,0FFh,0FFh ; je 0x64fcc2
cmp eax, 0Bh
je short loc_64fe2b
cmp eax, 9
je short loc_64fe2b
cmp eax, 012h
db 0Fh,085h,0A3h,0FEh,0FFh,0FFh ; jne 0x64fcc4
mov esi, 2
db 0E9h,099h,0FEh,0FFh,0FFh ; jmp 0x64fcc4
loc_64fe2b:
mov esi, 1
db 0E9h,08Fh,0FEh,0FFh,0FFh ; jmp 0x64fcc4
loc_64fe35:
mov eax, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
push esi
lea edx, [esp + 044h]
push edx
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr sub_6e3d10
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 048h]
mov ebx, dword ptr [esp + 044h]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 024h], edx
loc_64fe6d:
mov eax, dword ptr [ebp + 018h]
mov dword ptr [esp + 05Ch], eax
add eax, -8
cmp eax, 0Ah
mov dword ptr [esp + 020h], ebx
db 0Fh,087h,02Fh,01h,00h,00h ; ja 0x64ffb3
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x65011c]
dd offset loc_65011c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x650104]
dd offset loc_650104
loc_64fe92:
cmp dword ptr [edi + 03Ch], 5
mov ecx, dword ptr [edi + 05Ch]
je short loc_64fe9e
add ecx, 030h
loc_64fe9e:
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 058h]
fchs
fst dword ptr [esp + 010h]
jmp near ptr loc_64ff45
loc_64feba:
cmp dword ptr [edi + 03Ch], 5
mov ecx, dword ptr [edi + 05Ch]
je short loc_64fec6
add ecx, 030h
loc_64fec6:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 4]
jmp short loc_64ff2b
loc_64fed1:
mov ecx, dword ptr [edi + 05Ch]
add ecx, 03Ch
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 058h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], edi
fchs
fst dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
jmp near ptr loc_650013
loc_64ff1a:
mov eax, dword ptr [edi + 05Ch]
add eax, 03Ch
mov ecx, eax
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 010h], edx
loc_64ff2b:
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 058h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
fchs
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
loc_64ff45:
fsub dword ptr [esp + 01Ch]
mov edi, dword ptr [ecx + 8]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], edi
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
jmp near ptr loc_650013
loc_64ff71:
cmp dword ptr [edi + 03Ch], 5
mov ecx, dword ptr [edi + 05Ch]
je short loc_64ff7d
add ecx, 030h
loc_64ff7d:
mov eax, dword ptr [ecx]
fld dword ptr [esp + 01Ch]
mov edi, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], eax
fadd dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + 034h]
mov dword ptr [esp + 018h], edi
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 024h]
jmp short loc_650013
loc_64ffb3:
cmp dword ptr [edi + 03Ch], 5
mov ecx, dword ptr [edi + 05Ch]
je short loc_64ffbf
add ecx, 030h
loc_64ffbf:
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 8]
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 014h], eax
fld dword ptr [esp + 014h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 038h], 0
mov ebx, dword ptr [esp + 038h]
mov dword ptr [esp + 03Ch], 0
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esp + 038h]
mov dword ptr [esp + 018h], edi
fld dword ptr [esp + 018h]
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 034h], ecx
loc_650013:
mov ebp, dword ptr [esp + 054h]
cmp dword ptr [ebp + 0590h], 9
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
mov esi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], esi
jne near ptr loc_6500d1
cmp dword ptr [esp + 05Ch], 012h
je near ptr loc_6500d1
mov ecx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 054h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 8], edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ecx
lea edx, [esp + 040h]
push edx
mov ecx, esi
call near ptr sub_6bf230
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_65008e
lea ecx, [esi + 4]
loc_65008e:
fld dword ptr [esp + 028h]
push eax
fsub dword ptr [ecx]
lea eax, [esp + 02Ch]
push eax
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fsub dword ptr [ecx + 8]
lea ecx, [esp + 048h]
push ecx
fstp dword ptr [esp + 03Ch]
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov ecx, dword ptr [eax]
mov dword ptr [esp + 034h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov esi, dword ptr [eax + 8]
add esp, 0Ch
loc_6500d1:
mov eax, dword ptr [esp + 050h]
mov edi, eax
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6500ec:
dd offset loc_64fdef
dd offset loc_64fc64
dd offset loc_64fca2
loc_6500f8:
db 00h,00h,00h,00h,02h,02h,02h,00h,00h,01h,01h,090h
loc_650104:
dd offset loc_64feba
dd offset loc_64ff1a
dd offset loc_64fe92
dd offset loc_64fed1
dd offset loc_64ff71
dd offset loc_64ffb3
loc_65011c:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
