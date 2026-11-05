.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _eh_handler_6bdea0:near
extern dummy_4217B0:near
extern objects:byte
extern sub_40fc80:near
extern sub_4185c0:near
extern sub_543490:near
extern unk_871284:byte
extern unk_c1c800:byte
extern vector_constructor_403D60:near
public _ZN5CBike22ProcessEntityCollisionEP7CEntityP9CColPoint
public loc_6bdecf
public loc_6bdf31
public loc_6bdf35
public loc_6bdf4f
public loc_6bdfea
public loc_6be027
public loc_6be0a9
public loc_6be0f3
public loc_6be110
public loc_6be136
public loc_6be146
public loc_6be15a
public loc_6be16e
public loc_6be190
public loc_6be1dc
public loc_6be1f2
public loc_6be1f5
public loc_6be247
public loc_6be286
public loc_6be2a5
public loc_6be2b7
public loc_6be2d0
public loc_6be2ee
public loc_6be2f5
.text segment byte public use32 'CODE'
_ZN5CBike22ProcessEntityCollisionEP7CEntityP9CColPoint:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6bdea0
push eax
mov dword ptr fs:[0], esp
sub esp, 084h
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 010h
push edi
je short loc_6bdecf
or byte ptr [esi + 042Bh], 1
loc_6bdecf:
push ebx
push ebp
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [esi + 0710h]
mov edi, dword ptr [esp + 0A4h]
mov ebx, eax
mov eax, dword ptr [esi + 0714h]
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 071Ch]
lea ebp, [esi + 0710h]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esi + 040h]
test ah, 090h
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [esi + 0718h]
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 038h], edx
jne short loc_6bdf31
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
jne short loc_6bdf35
loc_6bdf31:
mov byte ptr [ecx + 6], 0
loc_6bdf35:
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_6bdf4f
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6bdf4f:
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [esi + 014h]
push 0
push ebp
mov ebp, dword ptr [esp + 0B0h]
lea eax, [esi + 0660h]
push eax
mov dword ptr [esp + 01Ch], ecx
push ebp
mov ecx, edi
mov dword ptr [esp + 024h], edx
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
push eax
push ecx
push ebx
push edx
call near ptr sub_4185c0
mov ecx, dword ptr [esi + 0460h]
add esp, 020h
test ecx, ecx
mov dword ptr [esp + 018h], eax
je near ptr loc_6be15a
mov al, byte ptr [esi + 07B6h]
test al, al
je near ptr loc_6be15a
call near ptr _ZN7CEntity11GetColModelEv
mov ebx, eax
test byte ptr ds:[unk_c1c800], 1
jne short loc_6bdfea
or dword ptr ds:[unk_c1c800], 1
push offset dummy_4217B0
push 020h
push 02Ch
push offset objects
mov dword ptr [esp + 0ACh], 0
call near ptr vector_constructor_403D60
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
loc_6bdfea:
mov eax, dword ptr [ebx + 02Ch]
mov cl, byte ptr [eax + 6]
test cl, cl
jne near ptr loc_6be15a
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 044h]
call near ptr _ZN7CMatrixC2ERKS_
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [eax + 03Ch], 5
mov eax, dword ptr [eax + 05Ch]
mov dword ptr [esp + 09Ch], 1
je short loc_6be027
add eax, 030h
loc_6be027:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 014h]
push ecx
push eax
lea edx, [esp + 090h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 07Ch]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
fadd dword ptr [esp + 028h]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 080h]
mov dword ptr [esp + 030h], eax
fadd dword ptr [esp + 02Ch]
mov eax, dword ptr [edi + 014h]
add esp, 0Ch
test eax, eax
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 078h]
jne short loc_6be0a9
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6be0a9:
mov ebx, dword ptr [edi + 014h]
push 0
push 0
push 0
push offset objects
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esi + 0460h]
push eax
push ebx
call near ptr _ZN7CEntity11GetColModelEv
push eax
lea edx, [esp + 05Ch]
push edx
call near ptr sub_4185c0
add esp, 020h
test eax, eax
mov dword ptr [esp + 014h], eax
jle short loc_6be146
cmp byte ptr [esi + 07B6h], 1
jne short loc_6be0f3
mov byte ptr [esi + 07B6h], 0
jmp short loc_6be146
loc_6be0f3:
test eax, eax
mov dword ptr [esp + 010h], 0
jle short loc_6be146
mov ebx, dword ptr [esp + 018h]
imul ebx, ebx, 02Ch
add ebx, ebp
mov ebp, offset objects
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6be110:
cmp dword ptr [esp + 018h], 01Fh
jge short loc_6be146
mov cl, byte ptr [ebp + 021h]
test cl, cl
jbe short loc_6be136
push ebp
mov ecx, ebx
call near ptr sub_40fc80
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
inc ecx
mov dword ptr [esp + 018h], ecx
add ebx, 02Ch
loc_6be136:
mov ecx, dword ptr [esp + 010h]
inc ecx
add ebp, 02Ch
cmp ecx, eax
mov dword ptr [esp + 010h], ecx
jl short loc_6be110
loc_6be146:
lea ecx, [esp + 040h]
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6be15a:
mov eax, dword ptr [esp + 02Ch]
mov cl, byte ptr [eax + 6]
test cl, cl
jne short loc_6be16e
mov byte ptr [eax + 6], 4
jmp near ptr loc_6be2a5
loc_6be16e:
lea eax, [esi + 07D0h]
lea ecx, [esi + 07C0h]
xor ebx, ebx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
lea ebp, [esi + 0668h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6be190:
fld dword ptr [ecx - 0B0h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp near ptr loc_6be286
fld dword ptr [ecx - 0B0h]
fcomp dword ptr [esp + ebx*4 + 030h]
fnstsw ax
test ah, 5
jp near ptr loc_6be286
mov eax, dword ptr [esp + 028h]
mov dl, byte ptr [ebp + 01Dh]
inc eax
mov dword ptr [esp + 028h], eax
mov byte ptr [ebx + esi*1 + 0574h], dl
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
je short loc_6be1dc
cmp al, 4
jne short loc_6be247
loc_6be1dc:
mov dword ptr [ecx], edi
push ecx
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6be1f2
add eax, 030h
jmp short loc_6be1f5
loc_6be1f2:
lea eax, [edi + 4]
loc_6be1f5:
fld dword ptr [ebp - 8]
fsub dword ptr [eax]
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [ebp - 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp]
mov edx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov dl, byte ptr [edi + 036h]
mov ecx, dword ptr [esp + 014h]
and dl, 7
cmp dl, 2
jne short loc_6be247
mov al, byte ptr [ebx + edi*1 + 0574h]
mov byte ptr [ebx + esi*1 + 0574h], al
loc_6be247:
mov dl, byte ptr [ebp + 01Bh]
mov byte ptr [esi + 0BAh], dl
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
jne short loc_6be286
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 048Ch], edi
xor edx, dword ptr [edi + 01Ch]
mov eax, dword ptr [esi + 01Ch]
and edx, 040000000h
xor eax, edx
mov dword ptr [esi + 01Ch], eax
mov edx, dword ptr [edi + 01Ch]
xor edx, eax
mov eax, dword ptr [edi + 01Ch]
and edx, 07FFFFFFFh
xor edx, eax
mov dword ptr [esi + 01Ch], edx
loc_6be286:
mov eax, dword ptr [esp + 010h]
inc ebx
add ecx, 4
add eax, 0Ch
add ebp, 02Ch
cmp ebx, 4
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_6be190
loc_6be2a5:
mov eax, dword ptr [esp + 018h]
test eax, eax
pop ebp
pop ebx
jg short loc_6be2b7
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
jle short loc_6be2f5
loc_6be2b7:
push edi
mov ecx, esi
call near ptr sub_543490
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
je short loc_6be2d0
push esi
mov ecx, edi
call near ptr sub_543490
loc_6be2d0:
mov eax, dword ptr [esp + 010h]
test eax, eax
jle short loc_6be2f5
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 1
je short loc_6be2ee
cmp cl, 4
jne short loc_6be2f5
test byte ptr [edi + 040h], 4
je short loc_6be2f5
loc_6be2ee:
or dword ptr [esi + 01Ch], 01000h
loc_6be2f5:
mov ecx, dword ptr [esp + 08Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 090h
ret 8
db 090h,090h
.text ends
end
