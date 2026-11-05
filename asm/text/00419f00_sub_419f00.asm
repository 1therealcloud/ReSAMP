.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ColBox__set:near
extern TheCamera:byte
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_419f00:near
extern g_blendDistInv_:byte
extern sub_415590:near
extern sub_415cf0:near
extern sub_417f20:near
extern sub_50ce80:near
extern unk_858bfc:byte
extern unk_9655cc:byte
extern unk_9655d8:byte
extern unk_9655e4:byte
public sub_419f00
public loc_419f3d
public loc_419f55
public loc_419f74
public loc_41a097
public loc_41a09e
public loc_41a0f0
public loc_41a13f
public loc_41a146
public loc_41a161
public loc_41a16d
public loc_41a188
public loc_41a1c0
public loc_41a1ce
public loc_41a1d5
public loc_41a1d7
public loc_41a252
public loc_41a2a6
public loc_41a2ad
public loc_41a2c8
public loc_41a345
public loc_41a34c
public loc_41a36e
public loc_41a391
public loc_41a3ae
public loc_41a3c5
public loc_41a415
public loc_41a41c
public loc_41a437
public loc_41a4b4
public loc_41a4bb
public loc_41a4dd
public loc_41a4f4
public loc_41a500
public loc_41a54f
public loc_41a556
public loc_41a571
public loc_41a579
public loc_41a57d
.text segment byte public use32 'CODE'
sub_419f00:
push -1
push offset _eh_handler_419f00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0118h
push ebx
mov ebx, dword ptr [esp + 0134h]
test byte ptr [ebx + 01Ch], 1
mov byte ptr [esp + 6], 0
je short loc_419f3d
push ebx
mov ecx, offset TheCamera
call near ptr sub_50ce80
test al, al
je short loc_419f55
loc_419f3d:
xor al, al
pop ebx
mov ecx, dword ptr [esp + 0118h]
mov dword ptr fs:[0], ecx
add esp, 0124h
ret
loc_419f55:
mov eax, dword ptr [ebx + 014h]
push ebp
push esi
push edi
xor edi, edi
cmp eax, edi
jne short loc_419f74
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_419f74:
mov eax, dword ptr [ebx + 014h]
mov dword ptr [esp + 0104h], edi
mov dword ptr [esp + 0108h], edi
lea ecx, [esp + 0C4h]
push ecx
push eax
mov dword ptr [esp + 0138h], edi
call near ptr _Z6InvertRK7CMatrixRS_
mov edx, dword ptr [esp + 0144h]
mov esi, dword ptr [esp + 0140h]
add esp, 8
push edx
push esi
lea ecx, [esp + 094h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 0C8h]
push ecx
lea edx, [esp + 0C0h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
push eax
lea eax, [esp + 090h]
push eax
lea ecx, [esp + 0CCh]
push ecx
lea edx, [esp + 0B8h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
push eax
lea ecx, [esp + 074h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov eax, dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 070h]
mov edx, dword ptr [esp + 074h]
push 0FFh
push edi
mov dword ptr [esp + 038h], eax
push edi
mov dword ptr [esp + 040h], ecx
mov ecx, dword ptr [esi + 0Ch]
lea eax, [esp + 03Ch]
push eax
push ecx
lea ecx, [esp + 058h]
mov dword ptr [esp + 04Ch], edx
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov edx, dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 080h]
mov ecx, dword ptr [esp + 084h]
push 0FFh
push edi
mov dword ptr [esp + 038h], edx
push edi
lea edx, [esp + 03Ch]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esi + 0Ch]
push edx
mov dword ptr [esp + 048h], ecx
push eax
lea ecx, [esp + 06Ch]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea ecx, [esp + 0C4h]
mov dword ptr [esp + 0130h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov ebx, eax
mov ebp, dword ptr [ebx + 02Ch]
cmp ebp, edi
mov dword ptr [esp + 018h], ebp
jne short loc_41a09e
loc_41a097:
xor al, al
jmp near ptr loc_41a57d
loc_41a09e:
push 0FFh
push edi
push edi
lea ecx, [ebx + 0Ch]
push ecx
push ebx
lea ecx, [esp + 080h]
call near ptr ColBox__set
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr sub_415590
add esp, 0Ch
test al, al
je short loc_41a097
movsx edi, word ptr [ebp]
dec edi
mov esi, dword ptr ds:[unk_9655cc]
js near ptr loc_41a16d
lea ebp, [edi + edi*4]
shl ebp, 2
jmp short loc_41a0f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_41a0f0:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx + 8]
add eax, ebp
push eax
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr sub_417f20
add esp, 0Ch
test al, al
je short loc_41a161
mov eax, dword ptr ds:[unk_9655d8]
cmp eax, 063h
jge near ptr loc_41a1ce
mov cl, byte ptr [esp + 012h]
shl eax, 4
add eax, esi
test cl, cl
mov byte ptr [eax], 0
jne short loc_41a13f
mov edx, dword ptr [esp + 0140h]
mov dword ptr [eax + 4], edx
mov byte ptr [esp + 012h], 1
jmp short loc_41a146
loc_41a13f:
mov dword ptr [eax + 4], 0
loc_41a146:
mov ecx, dword ptr ds:[unk_9655d8]
mov eax, ecx
shl eax, 4
add eax, esi
inc ecx
mov dword ptr ds:[unk_9655d8], ecx
mov word ptr [eax + 0Ah], di
mov byte ptr [eax], 2
loc_41a161:
dec edi
sub ebp, 014h
test edi, edi
jge short loc_41a0f0
mov ebp, dword ptr [esp + 018h]
loc_41a16d:
mov al, byte ptr ds:[unk_9655e4]
mov byte ptr [esp + 013h], al
mov eax, dword ptr [ebx + 02Ch]
xor edi, edi
cmp eax, edi
je short loc_41a188
push eax
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData
add esp, 4
loc_41a188:
mov ecx, dword ptr [ebp + 014h]
mov ax, word ptr [ebp + 4]
cmp ax, di
mov ebx, dword ptr [ebp + 01Ch]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [ebp + 018h]
mov dword ptr [esp + 040h], ebx
mov dword ptr [esp + 03Ch], ecx
je near ptr loc_41a4f4
test byte ptr [ebp + 7], 2
je near ptr loc_41a3ae
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 020h], edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_41a1c0:
test byte ptr [ebp + 7], 2
je short loc_41a1d5
mov edx, dword ptr [ebp + 018h]
mov eax, dword ptr [edx - 4]
jmp short loc_41a1d7
loc_41a1ce:
mov al, 1
jmp near ptr loc_41a57d
loc_41a1d5:
xor eax, eax
loc_41a1d7:
cmp dword ptr [esp + 028h], eax
jge near ptr loc_41a4f4
mov ebp, dword ptr [ebp + 018h]
mov edx, dword ptr [esp + 020h]
push 0FFh
sub ebp, edx
push 0
sub ebp, 020h
push 0
lea eax, [ebp + 0Ch]
push eax
push ebp
lea ecx, [esp + 0120h]
call near ptr ColBox__set
lea ecx, [esp + 010Ch]
push ecx
lea edx, [esp + 05Ch]
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr sub_415590
add esp, 0Ch
test al, al
je near ptr loc_41a391
movsx edi, word ptr [ebp + 018h]
movsx ecx, word ptr [ebp + 01Ah]
cmp edi, ecx
jg near ptr loc_41a391
mov eax, dword ptr [esp + 040h]
lea edx, [edi + edi*4]
lea ecx, [eax + edx*2]
mov edx, dword ptr [esp + 03Ch]
lea eax, [edx + edi*8]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 01Ch], eax
loc_41a252:
mov ebx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
push ebx
push ecx
push edx
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 054h]
push ecx
call near ptr sub_415cf0
add esp, 014h
test al, al
je short loc_41a2c8
mov eax, dword ptr ds:[unk_9655d8]
cmp eax, 063h
jge near ptr loc_41a1ce
mov cl, byte ptr [esp + 012h]
shl eax, 4
add eax, esi
test cl, cl
mov byte ptr [eax], 0
jne short loc_41a2a6
mov edx, dword ptr [esp + 0140h]
mov dword ptr [eax + 4], edx
mov byte ptr [esp + 012h], 1
jmp short loc_41a2ad
loc_41a2a6:
mov dword ptr [eax + 4], 0
loc_41a2ad:
mov ecx, dword ptr ds:[unk_9655d8]
mov eax, ecx
shl eax, 4
add eax, esi
inc ecx
mov dword ptr ds:[unk_9655d8], ecx
mov word ptr [eax + 8], di
mov byte ptr [eax], 1
loc_41a2c8:
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_41a36e
mov ecx, dword ptr [esp + 014h]
movsx eax, word ptr [ecx + 4]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858bfc]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_41a36e
push ebx
push ecx
mov ecx, dword ptr [esp + 024h]
push ecx
lea edx, [esp + 050h]
push edx
lea eax, [esp + 068h]
push eax
call near ptr sub_415cf0
add esp, 014h
test al, al
je short loc_41a36e
mov eax, dword ptr ds:[unk_9655d8]
cmp eax, 063h
jge near ptr loc_41a1ce
mov cl, byte ptr [esp + 012h]
shl eax, 4
add eax, esi
test cl, cl
mov byte ptr [eax], 0
jne short loc_41a345
mov ecx, dword ptr [esp + 0140h]
mov dword ptr [eax + 4], ecx
mov byte ptr [esp + 012h], 1
jmp short loc_41a34c
loc_41a345:
mov dword ptr [eax + 4], 0
loc_41a34c:
mov ecx, dword ptr ds:[unk_9655d8]
mov eax, ecx
shl eax, 4
add eax, esi
inc ecx
mov edx, 0FFFFh
mov dword ptr ds:[unk_9655d8], ecx
sub edx, edi
mov word ptr [eax + 8], dx
mov byte ptr [eax], 1
loc_41a36e:
mov ebx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
movsx eax, word ptr [ebp + 01Ah]
inc edi
add ebx, 8
add edx, 0Ah
cmp edi, eax
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 014h], edx
jle near ptr loc_41a252
loc_41a391:
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 018h]
inc ecx
add eax, 01Ch
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 020h], eax
jmp near ptr loc_41a1c0
loc_41a3ae:
movsx edi, ax
dec edi
js near ptr loc_41a4f4
lea edx, [edi + edi*4]
lea eax, [ecx + edi*8]
lea ebx, [ebx + edx*2]
mov dword ptr [esp + 014h], eax
loc_41a3c5:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 014h]
push ecx
push ebx
push edx
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 054h]
push ecx
call near ptr sub_415cf0
add esp, 014h
test al, al
je short loc_41a437
mov eax, dword ptr ds:[unk_9655d8]
cmp eax, 063h
jge near ptr loc_41a1ce
mov cl, byte ptr [esp + 012h]
shl eax, 4
add eax, esi
test cl, cl
mov byte ptr [eax], 0
jne short loc_41a415
mov edx, dword ptr [esp + 0140h]
mov dword ptr [eax + 4], edx
mov byte ptr [esp + 012h], 1
jmp short loc_41a41c
loc_41a415:
mov dword ptr [eax + 4], 0
loc_41a41c:
mov ecx, dword ptr ds:[unk_9655d8]
mov eax, ecx
shl eax, 4
add eax, esi
inc ecx
mov dword ptr ds:[unk_9655d8], ecx
mov word ptr [eax + 8], di
mov byte ptr [eax], 1
loc_41a437:
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_41a4dd
movsx eax, word ptr [ebx + 4]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858bfc]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_41a4dd
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 014h]
push ecx
push ebx
push edx
lea eax, [esp + 050h]
push eax
lea ecx, [esp + 068h]
push ecx
call near ptr sub_415cf0
add esp, 014h
test al, al
je short loc_41a4dd
mov eax, dword ptr ds:[unk_9655d8]
cmp eax, 063h
jge near ptr loc_41a1ce
mov cl, byte ptr [esp + 012h]
shl eax, 4
add eax, esi
test cl, cl
mov byte ptr [eax], 0
jne short loc_41a4b4
mov edx, dword ptr [esp + 0140h]
mov dword ptr [eax + 4], edx
mov byte ptr [esp + 012h], 1
jmp short loc_41a4bb
loc_41a4b4:
mov dword ptr [eax + 4], 0
loc_41a4bb:
mov ecx, dword ptr ds:[unk_9655d8]
mov eax, ecx
shl eax, 4
add eax, esi
inc ecx
mov dword ptr ds:[unk_9655d8], ecx
mov ecx, 0FFFFh
sub ecx, edi
mov word ptr [eax + 8], cx
mov byte ptr [eax], 1
loc_41a4dd:
mov edx, dword ptr [esp + 014h]
dec edi
sub edx, 8
sub ebx, 0Ah
test edi, edi
mov dword ptr [esp + 014h], edx
jge near ptr loc_41a3c5
loc_41a4f4:
movsx edi, word ptr [ebp + 2]
dec edi
js short loc_41a579
mov ebp, edi
imul ebp, ebp, 01Ch
loc_41a500:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx + 0Ch]
add eax, ebp
push eax
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr sub_415590
add esp, 0Ch
test al, al
je short loc_41a571
mov eax, dword ptr ds:[unk_9655d8]
cmp eax, 063h
jge near ptr loc_41a1ce
mov cl, byte ptr [esp + 012h]
shl eax, 4
add eax, esi
test cl, cl
mov byte ptr [eax], 0
jne short loc_41a54f
mov edx, dword ptr [esp + 0140h]
mov dword ptr [eax + 4], edx
mov byte ptr [esp + 012h], 1
jmp short loc_41a556
loc_41a54f:
mov dword ptr [eax + 4], 0
loc_41a556:
mov ecx, dword ptr ds:[unk_9655d8]
mov eax, ecx
shl eax, 4
add eax, esi
inc ecx
mov dword ptr ds:[unk_9655d8], ecx
mov word ptr [eax + 0Ch], di
mov byte ptr [eax], 3
loc_41a571:
dec edi
sub ebp, 01Ch
test edi, edi
jge short loc_41a500
loc_41a579:
mov al, byte ptr [esp + 012h]
loc_41a57d:
mov ecx, dword ptr [esp + 0128h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0124h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
