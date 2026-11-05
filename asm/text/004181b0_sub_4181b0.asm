.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_4181b0:near
extern sub_415590:near
extern sub_415cf0:near
extern sub_417f20:near
public sub_4181b0
public loc_418273
public loc_4182cb
public loc_4183da
public loc_4183de
public loc_41843b
public loc_418480
public loc_4184d0
public loc_418521
public loc_418524
public loc_418536
public loc_418551
.text segment byte public use32 'CODE'
sub_4181b0:
push -1
push offset _eh_handler_4181b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010Ch
mov eax, dword ptr [esp + 011Ch]
fld dword ptr [eax + 8]
push ebp
push esi
push edi
mov ebp, dword ptr [esp + 0138h]
mov esi, eax
mov ecx, 5
lea edi, [esp + 048h]
rep movsd
mov ecx, dword ptr [esp + 012Ch]
mov esi, eax
lea edi, [esp + 07Ch]
fadd dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fadd dword ptr [ecx + 4]
fld dword ptr [eax]
fadd dword ptr [ecx]
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 0Ch]
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 0130h]
test eax, eax
mov dword ptr [esp + 02Ch], ecx
mov ecx, 5
rep movsd
mov ecx, 5
lea esi, [esp + 024h]
lea edi, [esp + 090h]
mov dword ptr [esp + 030h], edx
rep movsd
jle near ptr loc_418551
mov ecx, dword ptr [esp + 0134h]
add ecx, 4
push ebx
mov ebx, dword ptr [esp + 0140h]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 020h], eax
loc_418273:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx]
test eax, eax
mov dword ptr [esp + 014h], eax
je near ptr loc_4183da
mov ecx, 5
lea esi, [esp + 080h]
lea edi, [esp + 04Ch]
rep movsd
mov ecx, 5
lea esi, [esp + 094h]
lea edi, [esp + 028h]
rep movsd
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
jne short loc_4182cb
mov ecx, eax
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 014h]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
mov eax, dword ptr [esp + 014h]
loc_4182cb:
mov edi, dword ptr [eax + 014h]
mov ecx, eax
call near ptr _ZN7CEntity11GetColModelEv
mov esi, dword ptr [eax + 02Ch]
test esi, esi
mov dword ptr [esp + 048h], esi
je near ptr loc_418536
mov eax, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 018h]
mov dword ptr [esp + 018h], eax
xor eax, eax
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 0114h], eax
mov dword ptr [esp + 0118h], eax
lea edx, [esp + 0D4h]
push edx
push edi
mov dword ptr [esp + 012Ch], eax
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 050h]
push ecx
lea ecx, [esp + 0B0h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
lea edx, [esp + 0B8h]
push edx
lea eax, [esp + 0D8h]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
push eax
lea edx, [esp + 0ACh]
push edx
lea eax, [esp + 0DCh]
push eax
lea ecx, [esp + 0D4h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
push eax
lea ecx, [esp + 068h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov eax, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 068h]
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [ebp]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [esp + 070h]
mov dword ptr [esp + 054h], ecx
mov ecx, dword ptr [esp + 078h]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 030h], ecx
shl eax, 4
add eax, ebx
lea ecx, [esp + 0D4h]
mov dword ptr [eax + 4], edx
mov byte ptr [eax], 0
mov dword ptr [esp + 0124h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp short loc_4183de
loc_4183da:
mov esi, dword ptr [esp + 048h]
loc_4183de:
mov ecx, dword ptr [esp + 010h]
movzx eax, byte ptr [ecx - 4]
dec eax
je near ptr loc_418480
dec eax
je short loc_41843b
dec eax
jne near ptr loc_418536
mov di, word ptr [ecx + 8]
mov ecx, dword ptr [esi + 0Ch]
movzx eax, di
imul eax, eax, 01Ch
add eax, ecx
push eax
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 054h]
push ecx
call near ptr sub_415590
add esp, 0Ch
test al, al
je near ptr loc_418536
mov ecx, dword ptr [ebp]
mov eax, ecx
shl eax, 4
add eax, ebx
inc ecx
mov dword ptr [ebp], ecx
mov word ptr [eax + 0Ch], di
mov byte ptr [eax], 3
jmp near ptr loc_418524
loc_41843b:
mov di, word ptr [ecx + 6]
movzx eax, di
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
lea eax, [eax + edx*4]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 054h]
push edx
call near ptr sub_417f20
add esp, 0Ch
test al, al
je near ptr loc_418536
mov ecx, dword ptr [ebp]
mov eax, ecx
shl eax, 4
add eax, ebx
inc ecx
mov dword ptr [ebp], ecx
mov word ptr [eax + 0Ah], di
mov byte ptr [eax], 2
jmp near ptr loc_418524
loc_418480:
mov di, word ptr [ecx + 4]
cmp di, 07FFFh
jae short loc_4184d0
mov ecx, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
movzx eax, di
lea edx, [eax + eax*4]
lea edx, [ecx + edx*2]
mov ecx, dword ptr [esp + 020h]
push edx
lea edx, [ecx + eax*8]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 05Ch]
push ecx
call near ptr sub_415cf0
add esp, 014h
test al, al
je short loc_418536
mov ecx, dword ptr [ebp]
mov eax, ecx
shl eax, 4
add eax, ebx
inc ecx
mov dword ptr [ebp], ecx
mov word ptr [eax + 8], di
jmp short loc_418521
loc_4184d0:
mov edx, dword ptr [esp + 024h]
mov esi, 0FFFFh
push edx
mov edx, dword ptr [esp + 01Ch]
sub esi, edi
movzx eax, si
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*2]
mov edx, dword ptr [esp + 020h]
push ecx
lea eax, [edx + eax*8]
push eax
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr sub_415cf0
add esp, 014h
test al, al
je short loc_418536
mov ecx, dword ptr [ebp]
mov eax, ecx
shl eax, 4
add eax, ebx
inc ecx
mov dword ptr [ebp], ecx
mov ecx, 0FFFFh
sub ecx, esi
mov word ptr [eax + 8], cx
loc_418521:
mov byte ptr [eax], 1
loc_418524:
mov eax, dword ptr [ebp]
shl eax, 4
add eax, ebx
mov dword ptr [eax + 4], 0
mov byte ptr [eax], 0
loc_418536:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 020h]
add ecx, 010h
dec eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 020h], eax
jne near ptr loc_418273
pop ebx
loc_418551:
mov ecx, dword ptr [ebp]
xor eax, eax
pop edi
test ecx, ecx
mov ecx, dword ptr [esp + 0114h]
pop esi
setg al
pop ebp
mov dword ptr fs:[0], ecx
add esp, 0118h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
