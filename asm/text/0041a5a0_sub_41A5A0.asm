.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox:near
extern _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane:near
extern _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _eh_handler_41a5a0:near
extern sub_50ce80:near
public _sub_41A5A0
public loc_41a5d5
public loc_41a5ea
public loc_41a609
public loc_41a665
public loc_41a6b1
public loc_41a6c2
public loc_41a6dc
public loc_41a6e9
public loc_41a720
public loc_41a72e
public loc_41a735
public loc_41a737
public loc_41a780
public loc_41a7ab
public loc_41a7c4
public loc_41a7d3
public loc_41a7f6
public loc_41a7f8
.text segment byte public use32 'CODE'
_sub_41A5A0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_41a5a0
push eax
mov dword ptr fs:[0], esp
sub esp, 074h
push esi
mov esi, dword ptr [esp + 08Ch]
test byte ptr [esi + 01Ch], 1
je short loc_41a5d5
push esi
mov ecx, offset TheCamera
call near ptr sub_50ce80
test al, al
je short loc_41a5ea
loc_41a5d5:
xor al, al
pop esi
mov ecx, dword ptr [esp + 074h]
mov dword ptr fs:[0], ecx
add esp, 080h
ret
loc_41a5ea:
mov eax, dword ptr [esi + 014h]
push ebx
push ebp
xor ebp, ebp
cmp eax, ebp
push edi
jne short loc_41a609
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_41a609:
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 07Ch], ebp
mov dword ptr [esp + 080h], ebp
lea ecx, [esp + 03Ch]
push ecx
push eax
mov dword ptr [esp + 094h], ebp
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ebx, dword ptr [eax + 02Ch]
cmp ebx, ebp
mov dword ptr [esp + 024h], ebx
je near ptr loc_41a7f6
movsx ecx, word ptr [ebx]
dec ecx
js short loc_41a6b1
mov eax, dword ptr [ebx + 8]
lea edx, [ecx + ecx*4]
lea edx, [eax + edx*4]
loc_41a665:
fld dword ptr [esp + 028h]
fsub dword ptr [edx]
fld dword ptr [esp + 02Ch]
fsub dword ptr [edx + 4]
fld dword ptr [esp + 030h]
fsub dword ptr [edx + 8]
fld dword ptr [esp + 034h]
fadd dword ptr [edx + 0Ch]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_41a72e
dec ecx
sub edx, 014h
cmp ecx, ebp
jge short loc_41a665
loc_41a6b1:
movsx esi, word ptr [ebx + 2]
dec esi
js short loc_41a6dc
mov eax, dword ptr [ebx + 0Ch]
mov edi, esi
imul edi, edi, 01Ch
add edi, eax
loc_41a6c2:
lea ecx, [esp + 028h]
push edi
push ecx
call near ptr _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
add esp, 8
test al, al
jne short loc_41a72e
dec esi
sub edi, 01Ch
cmp esi, ebp
jge short loc_41a6c2
loc_41a6dc:
cmp ebx, ebp
je short loc_41a6e9
push ebx
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData
add esp, 4
loc_41a6e9:
mov ax, word ptr [ebx + 4]
mov ebp, dword ptr [ebx + 014h]
mov edi, dword ptr [ebx + 01Ch]
mov ecx, dword ptr [ebx + 018h]
xor edx, edx
cmp ax, dx
mov dword ptr [esp + 020h], ebp
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 018h], ecx
je near ptr loc_41a7f6
test byte ptr [ebx + 7], 2
je near ptr loc_41a7c4
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], edx
nop
loc_41a720:
test byte ptr [ebx + 7], 2
je short loc_41a735
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [edx - 4]
jmp short loc_41a737
loc_41a72e:
mov al, 1
jmp near ptr loc_41a7f8
loc_41a735:
xor eax, eax
loc_41a737:
cmp dword ptr [esp + 010h], eax
jge near ptr loc_41a7f6
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [ebx + 018h]
sub edi, ecx
sub edi, 020h
lea eax, [esp + 028h]
push edi
push eax
call near ptr _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
add esp, 8
test al, al
je short loc_41a7ab
movsx esi, word ptr [edi + 018h]
movsx ecx, word ptr [edi + 01Ah]
cmp esi, ecx
jg short loc_41a7ab
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
lea eax, [esi + esi*4]
lea ebx, [edx + esi*8]
lea ebp, [ecx + eax*2]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_41a780:
mov edx, dword ptr [esp + 020h]
push ebp
push ebx
push edx
lea eax, [esp + 034h]
push eax
call near ptr _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
add esp, 010h
test al, al
jne short loc_41a72e
movsx ecx, word ptr [edi + 01Ah]
inc esi
add ebp, 0Ah
add ebx, 8
cmp esi, ecx
jle short loc_41a780
mov ebx, dword ptr [esp + 024h]
loc_41a7ab:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
inc ecx
add eax, 01Ch
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], eax
jmp near ptr loc_41a720
loc_41a7c4:
movsx esi, ax
dec esi
js short loc_41a7f6
lea edx, [esi + esi*4]
lea ebx, [ecx + esi*8]
lea edi, [edi + edx*2]
loc_41a7d3:
push edi
push ebx
lea eax, [esp + 030h]
push ebp
push eax
call near ptr _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
add esp, 010h
test al, al
jne near ptr loc_41a72e
dec esi
sub edi, 0Ah
sub ebx, 8
test esi, esi
jge short loc_41a7d3
loc_41a7f6:
xor al, al
loc_41a7f8:
mov ecx, dword ptr [esp + 084h]
pop edi
pop ebp
pop ebx
pop esi
mov dword ptr fs:[0], ecx
add esp, 080h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
