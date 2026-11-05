.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern fZero:byte
extern unk_858b8c:byte
public sub_563a80
public loc_563a97
public loc_563aa0
public loc_563ade
public loc_563af9
public loc_563b14
public loc_563b2f
public loc_563b32
public loc_563b73
public loc_563bb0
public loc_563c2c
public loc_563c55
public loc_563c84
public loc_563c91
public loc_563c94
public loc_563ca1
public loc_563cd1
public loc_563cde
public loc_563ce1
public loc_563ce4
public loc_563cf4
.text segment byte public use32 'CODE'
sub_563a80:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
sub esp, 01Ch
test eax, eax
je near ptr loc_563cf4
push ebx
push ebp
push esi
push edi
jmp short loc_563aa0
loc_563a97:
mov eax, dword ptr [esp + 010h]
jmp short loc_563aa0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_563aa0:
mov esi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov dword ptr [esp + 010h], ecx
je near ptr loc_563ce4
push 0
push -1
mov word ptr [esi + 02Ch], ax
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_563ce4
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563ade
lea eax, [esi + 4]
loc_563ade:
fld dword ptr [eax]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne near ptr loc_563ce4
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563af9
lea eax, [esi + 4]
loc_563af9:
fld dword ptr [eax]
fcomp dword ptr [esp + 04Ch]
fnstsw ax
test ah, 5
jp near ptr loc_563ce4
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563b14
lea eax, [esi + 4]
loc_563b14:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 041h
jne near ptr loc_563ce4
test ecx, ecx
je short loc_563b2f
add ecx, 030h
jmp short loc_563b32
loc_563b2f:
lea ecx, [esi + 4]
loc_563b32:
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 5
jp near ptr loc_563ce4
test byte ptr [esi + 0428h], 1
je near ptr loc_563ce4
mov al, byte ptr [esi + 03BAh]
cmp al, 2
je short loc_563b73
cmp al, 3
je short loc_563b73
cmp al, 4
je short loc_563b73
cmp al, 5
je short loc_563b73
cmp al, 03Dh
je short loc_563b73
cmp al, 03Ch
jne near ptr loc_563ce4
loc_563b73:
mov byte ptr [esi + 03BBh], 1
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 07D0h
mov ecx, esi
mov dword ptr [esi + 03BCh], edx
mov byte ptr [esp + 030h], 0
call near ptr _ZN7CEntity11GetColModelEv
mov ebp, dword ptr [eax + 02Ch]
xor ebx, ebx
cmp word ptr [ebp], bx
jle near ptr loc_563ce4
mov ecx, dword ptr [ebp + 8]
xor edi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_563bb0:
mov eax, dword ptr [esi + 014h]
add ecx, edi
push ecx
push eax
lea edx, [esp + 028h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [ebp + 8]
fadd dword ptr [edi + ecx*1 + 0Ch]
mov dword ptr [esp + 028h], eax
add esp, 0Ch
mov dword ptr [esp + 018h], edx
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_563c2c
fld dword ptr [esp + 014h]
fsub dword ptr [edi + ecx*1 + 0Ch]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jp short loc_563c2c
fld dword ptr [esp + 018h]
fadd dword ptr [edi + ecx*1 + 0Ch]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne short loc_563c2c
fld dword ptr [esp + 018h]
fsub dword ptr [edi + ecx*1 + 0Ch]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 5
jp short loc_563c2c
mov byte ptr [esp + 030h], 1
loc_563c2c:
movsx edx, word ptr [ebp]
inc ebx
add edi, 014h
cmp ebx, edx
jl near ptr loc_563bb0
mov al, byte ptr [esp + 030h]
test al, al
je near ptr loc_563ce4
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563c55
lea eax, [esi + 4]
loc_563c55:
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b8c]
fcomp dword ptr [eax]
fld dword ptr ds:[fZero]
fnstsw ax
fcomp dword ptr [esi + 044h]
test ah, 5
fnstsw ax
jp short loc_563c84
test ah, 041h
jne short loc_563c91
fld dword ptr ds:[fZero]
jmp short loc_563c94
loc_563c84:
test ah, 5
jp short loc_563c91
fld dword ptr ds:[fZero]
jmp short loc_563c94
loc_563c91:
fld dword ptr [esi + 044h]
loc_563c94:
test ecx, ecx
fstp dword ptr [esi + 044h]
lea eax, [ecx + 030h]
jne short loc_563ca1
lea eax, [esi + 4]
loc_563ca1:
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b8c]
fcomp dword ptr [eax + 4]
fld dword ptr ds:[fZero]
fnstsw ax
fcomp dword ptr [esi + 048h]
test ah, 5
fnstsw ax
jp short loc_563cd1
test ah, 041h
jne short loc_563cde
fld dword ptr ds:[fZero]
jmp short loc_563ce1
loc_563cd1:
test ah, 5
jp short loc_563cde
fld dword ptr ds:[fZero]
jmp short loc_563ce1
loc_563cde:
fld dword ptr [esi + 048h]
loc_563ce1:
fstp dword ptr [esi + 048h]
loc_563ce4:
mov eax, dword ptr [esp + 010h]
test eax, eax
jne near ptr loc_563a97
pop edi
pop esi
pop ebp
pop ebx
loc_563cf4:
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
