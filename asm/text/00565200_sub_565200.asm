.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public sub_565200
public loc_565220
public loc_565245
public loc_565248
public loc_5652e8
public loc_5652ec
public loc_5652f7
.text segment byte public use32 'CODE'
sub_565200:
mov eax, dword ptr [esp + 4]
sub esp, 020h
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
je near ptr loc_5652f7
push ebp
mov ebp, dword ptr [esp + 03Ch]
push esi
push edi
mov edi, dword ptr [esp + 040h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_565220:
mov esi, dword ptr [ebx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je near ptr loc_5652ec
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_565245
add eax, 030h
jmp short loc_565248
loc_565245:
lea eax, [esi + 4]
loc_565248:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [eax + 4]
fsub dword ptr [edi]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov ecx, dword ptr [eax + 024h]
mov edx, dword ptr [esp + 03Ch]
fstp dword ptr [esp + 01Ch]
push edx
fld dword ptr [esp + 024h]
lea eax, [esp + 020h]
fsub dword ptr [edi + 4]
mov dword ptr [esp + 02Ch], ecx
push eax
lea ecx, [esp + 018h]
fstp dword ptr [esp + 028h]
push ecx
fld dword ptr [esp + 030h]
fsub dword ptr [edi + 8]
fstp dword ptr [esp + 030h]
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 044h]
push eax
lea ecx, [esp + 02Ch]
push ecx
mov dword ptr [esp + 038h], edx
call near ptr _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
add esp, 014h
test al, al
je short loc_5652ec
mov ax, word ptr [ebp]
cmp ax, word ptr [esp + 048h]
jge short loc_5652ec
mov ecx, dword ptr [esp + 04Ch]
test ecx, ecx
je short loc_5652e8
movsx edx, ax
mov dword ptr [ecx + edx*4], esi
loc_5652e8:
inc word ptr [ebp]
loc_5652ec:
test ebx, ebx
jne near ptr loc_565220
pop edi
pop esi
pop ebp
loc_5652f7:
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h
.text ends
end
