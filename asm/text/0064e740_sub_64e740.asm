.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern fMinusOne:byte
extern sub_6bf230:near
extern sub_6e3d10:near
extern unk_858ef0:byte
public sub_64e740
public loc_64e792
public loc_64e79c
public loc_64e7a6
public loc_64e7c6
public loc_64e7cd
public loc_64e7d1
public loc_64e7d5
public loc_64e81e
public loc_64e82a
public loc_64e851
public loc_64e85d
public loc_64e873
public loc_64e89d
public loc_64e8b7
public loc_64e8cb
public loc_64e8d7
public loc_64e91b
public loc_64e91f
public loc_64e97a
public loc_64e98e
public loc_64e9c5
public loc_64ea16
public loc_64ea7a
public loc_64eaef
public loc_64eb42
public loc_64eb4d
public loc_64eb5e
public loc_64eb7c
public loc_64eb8a
public loc_64ebc1
public loc_64ebdf
public loc_64ebf3
public loc_64ec55
public loc_64ec58
public loc_64ec5b
public loc_64ec7c
.text segment byte public use32 'CODE'
sub_64e740:
sub esp, 030h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 044h]
movsx eax, word ptr [esi + 022h]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [esi + 0590h], 9
db 0Fh,084h,0B3h,02h,00h,00h ; je 0x64ea16
mov ecx, dword ptr [esi + 0384h]
mov edx, dword ptr [ecx + 0CCh]
shr edx, 9
test dl, 1
db 0Fh,085h,09Bh,02h,00h,00h ; jne 0x64ea16
cmp byte ptr [ecx + 0DEh], 065h
mov ebx, dword ptr [esp + 04Ch]
jne short loc_64e79c
cmp ebx, 0Bh
je short loc_64e792
cmp ebx, 9
jne short loc_64e79c
loc_64e792:
mov dword ptr [esp + 048h], 0
jmp short loc_64e7a6
loc_64e79c:
mov eax, dword ptr [ecx + 0D4h]
mov dword ptr [esp + 048h], eax
loc_64e7a6:
cmp ebx, 0Ah
je short loc_64e7cd
cmp ebx, 8
je short loc_64e7cd
cmp ebx, 0Bh
je short loc_64e7c6
cmp ebx, 9
je short loc_64e7c6
cmp ebx, 012h
jne short loc_64e7d1
mov eax, 2
jmp short loc_64e7d5
loc_64e7c6:
mov eax, 1
jmp short loc_64e7d5
loc_64e7cd:
xor eax, eax
jmp short loc_64e7d5
loc_64e7d1:
mov eax, dword ptr [esp + 048h]
loc_64e7d5:
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push eax
lea edx, [esp + 038h]
push edx
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr sub_6e3d10
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
add ebx, -8
cmp ebx, 3
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
db 0Fh,087h,0B4h,00h,00h,00h ; ja 0x64e8cb
db 0FFh,024h,09Dh,07Ch,0ECh,064h,00h ; jmp dword ptr [ebx*4 + 0x64ec7c]
loc_64e81e:
cmp dword ptr [edi + 03Ch], 5
mov edi, dword ptr [edi + 05Ch]
je short loc_64e82a
add edi, 030h
loc_64e82a:
mov eax, dword ptr [edi]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 048h]
mov ecx, dword ptr [edi + 4]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [edi + 8]
fchs
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 018h], edx
jmp near ptr loc_64e91b
loc_64e851:
cmp dword ptr [edi + 03Ch], 5
mov edi, dword ptr [edi + 05Ch]
je short loc_64e85d
add edi, 030h
loc_64e85d:
mov eax, dword ptr [edi]
mov dword ptr [esp + 010h], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [edi + 8]
mov dword ptr [esp + 018h], edx
jmp short loc_64e8b7
loc_64e873:
mov eax, dword ptr [edi + 05Ch]
add eax, 03Ch
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 048h]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
fchs
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
jmp short loc_64e91b
loc_64e89d:
mov ecx, dword ptr [edi + 05Ch]
add ecx, 03Ch
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 014h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], ecx
loc_64e8b7:
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 034h]
fchs
jmp short loc_64e91f
loc_64e8cb:
cmp dword ptr [edi + 03Ch], 5
mov edi, dword ptr [edi + 05Ch]
je short loc_64e8d7
add edi, 030h
loc_64e8d7:
mov edx, dword ptr [edi]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [esp + 014h], eax
mov ecx, dword ptr [edi + 8]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 034h], 0
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 038h], 0
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 03Ch], 0
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 030h], ecx
loc_64e91b:
fld dword ptr [esp + 028h]
loc_64e91f:
fld dword ptr [esp + 010h]
fsub st(0), st(1)
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 01Ch], edx
fstp st(0)
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 038h]
fsub dword ptr [esp + 030h]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esi + 0594h]
cmp eax, 1
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 024h], ecx
je short loc_64e97a
mov edx, dword ptr [esi + 0384h]
test byte ptr [edx + 0CCh], 8
je short loc_64e98e
cmp eax, 4
je short loc_64e98e
loc_64e97a:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0D4h]
fsubr dword ptr ds:[unk_858ef0]
fstp dword ptr [esp + 024h]
loc_64e98e:
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 01Ch]
push ecx
push eax
lea edx, [esp + 03Ch]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
test ecx, ecx
mov dword ptr [esp + 024h], eax
lea eax, [ecx + 030h]
jne short loc_64e9c5
lea eax, [esi + 4]
loc_64e9c5:
mov edx, dword ptr [eax]
mov dword ptr [esp + 034h], edx
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 01Ch]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 038h], edx
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 03Ch], eax
fld dword ptr [esp + 038h]
lea edx, [esp + 010h]
fadd dword ptr [esp + 020h]
push edx
push ecx
lea eax, [esp + 03Ch]
fstp dword ptr [esp + 028h]
push eax
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov eax, dword ptr [esp + 030h]
jmp near ptr loc_64ec58
loc_64ea16:
mov ebx, dword ptr [esp + 04Ch]
cmp ebx, 012h
jne near ptr loc_64eaef
mov edx, dword ptr [esi + 0384h]
push 2
lea ecx, [esp + 038h]
push ecx
movzx ecx, byte ptr [edx + 0DEh]
imul ecx, ecx, 094h
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr sub_6e3d10
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 03Ch]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
fchs
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edi + 03Ch]
mov dword ptr [esp + 030h], edx
fld dword ptr [esp + 030h]
cmp eax, 5
mov eax, dword ptr [edi + 05Ch]
fchs
mov dword ptr [esp + 02Ch], ecx
je short loc_64ea7a
add eax, 030h
loc_64ea7a:
mov ecx, dword ptr [eax]
mov esi, dword ptr [esi + 014h]
mov dword ptr [esp + 010h], ecx
fld dword ptr [esp + 010h]
mov edx, dword ptr [eax + 4]
fadd st(0), st(2)
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], eax
fadd dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], ecx
lea ecx, [esp + 01Ch]
push ecx
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 03Ch]
fadd st(0), st(1)
mov dword ptr [esp + 024h], edx
lea edx, [esp + 038h]
push esi
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
fstp st(0)
push edx
fstp st(0)
mov dword ptr [esp + 030h], eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
jmp near ptr loc_64ec55
loc_64eaef:
mov ecx, dword ptr [esi + 0384h]
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push 0
lea eax, [esp + 038h]
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr sub_6e3d10
cmp ebx, 0Bh
mov edx, dword ptr [esp + 034h]
mov ebp, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], ebp
mov dword ptr [esp + 030h], eax
je short loc_64eb4d
cmp ebx, 9
je short loc_64eb4d
cmp dword ptr [edi + 03Ch], 5
mov eax, dword ptr [edi + 05Ch]
je short loc_64eb42
add eax, 030h
loc_64eb42:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
jmp short loc_64eb5e
loc_64eb4d:
mov ecx, dword ptr [edi + 05Ch]
add ecx, 03Ch
mov eax, ecx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
loc_64eb5e:
cmp dword ptr [esi + 0590h], 9
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
jne short loc_64ebc1
cmp ebx, 9
je short loc_64eb7c
cmp ebx, 8
jne short loc_64eb8a
loc_64eb7c:
fld dword ptr [esp + 034h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 028h]
loc_64eb8a:
sub esp, 0Ch
mov edi, esp
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov edx, dword ptr [esp + 034h]
sub esp, 0Ch
mov dword ptr [edi + 8], eax
mov eax, dword ptr [esp + 048h]
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 034h]
push ecx
mov ecx, esi
call near ptr sub_6bf230
mov eax, dword ptr [esp + 024h]
jmp near ptr loc_64ec5b
loc_64ebc1:
cmp ebx, 9
mov edx, dword ptr [esi + 0384h]
fld dword ptr [edx + 0D4h]
je short loc_64ebdf
cmp ebx, 8
je short loc_64ebdf
fld dword ptr [esp + 010h]
fsub st(0), st(1)
jmp short loc_64ebf3
loc_64ebdf:
fld dword ptr [esp + 034h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 010h]
fadd st(0), st(1)
loc_64ebf3:
fstp dword ptr [esp + 010h]
mov esi, dword ptr [esi + 014h]
fstp st(0)
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], eax
fsub dword ptr [esp + 02Ch]
lea eax, [esp + 01Ch]
push eax
push esi
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 040h]
fsub dword ptr [esp + 038h]
mov dword ptr [esp + 028h], ecx
lea ecx, [esp + 03Ch]
push ecx
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 030h], edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], ecx
loc_64ec55:
mov eax, dword ptr [eax + 8]
loc_64ec58:
add esp, 0Ch
loc_64ec5b:
mov ecx, dword ptr [esp + 044h]
mov esi, dword ptr [esp + 01Ch]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [esp + 020h]
pop edi
mov dword ptr [edx + 4], esi
pop esi
pop ebp
mov dword ptr [edx + 8], eax
mov eax, ecx
pop ebx
add esp, 030h
ret
db 090h
loc_64ec7c:
dd offset loc_64e851
db 09Dh,0E8h,064h,00h,01Eh,0E8h,064h,00h,073h,0E8h,064h,00h,090h,090h,090h,090h
.text ends
end
