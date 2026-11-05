.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision19ProcessVerticalLineERK8CColLineRK7CMatrixR9CColModelR9CColPointRfbbP15CStoredCollPoly:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern fZero:byte
extern sub_40fc80:near
extern unk_858b1c:byte
extern unk_b7cd7c:byte
extern unk_b9b250:byte
public _sub_5636A0
public loc_5636f1
public loc_563702
public loc_56371e
public loc_563757
public loc_5637e0
public loc_5637f5
public loc_563813
public loc_563815
public loc_56382c
.text segment byte public use32 'CODE'
_sub_5636A0:
sub esp, 054h
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [eax]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 068h]
push edi
mov dword ptr [esp + 010h], ecx
mov ecx, 8
lea edi, [esp + 018h]
rep movsd
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 020h]
xor bl, bl
fcomp dword ptr ds:[fZero]
xor ebp, ebp
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 068h], 0FFFFFFFFh
fnstsw ax
test ah, 1
jne short loc_5636f1
mov dword ptr [esp + 068h], 1
loc_5636f1:
mov eax, dword ptr [esp + 010h]
test eax, eax
jne short loc_563702
cmp bl, 1
jne near ptr loc_56382c
loc_563702:
test bl, bl
jne short loc_56371e
mov edx, dword ptr [eax + 4]
mov esi, dword ptr [esp + 06Ch]
mov ebp, dword ptr [eax]
mov ecx, 8
lea edi, [esp + 018h]
mov dword ptr [esp + 010h], edx
rep movsd
loc_56371e:
mov eax, dword ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
xor bl, bl
cmp word ptr [ebp + 02Ch], ax
je short loc_5636f1
test byte ptr [ebp + 01Ch], 1
je short loc_5636f1
mov word ptr [ebp + 02Ch], ax
mov dword ptr [esp + 014h], 03F800000h
mov eax, dword ptr [ebp + 014h]
test eax, eax
jne short loc_563757
mov ecx, ebp
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebp + 014h]
push eax
lea ecx, [ebp + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_563757:
mov ecx, dword ptr [esp + 074h]
mov esi, dword ptr [ebp + 014h]
push 0
push 0
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 048h]
push eax
mov ecx, ebp
call near ptr _ZN7CEntity11GetColModelEv
push eax
lea ecx, [esp + 030h]
push esi
push ecx
call near ptr _ZN10CCollision19ProcessVerticalLineERK8CColLineRK7CMatrixR9CColModelR9CColPointRfbbP15CStoredCollPoly
add esp, 020h
test al, al
je near ptr loc_5636f1
cmp dword ptr ds:[unk_b7cd7c], 020h
jge near ptr loc_5636f1
fld dword ptr [esp + 030h]
mov eax, dword ptr [esp + 03Ch]
fsub dword ptr [esp + 040h]
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 068h]
fcomp dword ptr ds:[fZero]
cmp eax, 1
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 020h], ecx
fnstsw ax
jne short loc_5637e0
test ah, 041h
jne short loc_563813
mov edx, dword ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
dec edx
lea eax, [esp + 038h]
mov word ptr [ebp + 02Ch], dx
push eax
jmp short loc_5637f5
loc_5637e0:
test ah, 5
jp short loc_563813
mov ecx, dword ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
dec ecx
lea edx, [esp + 038h]
mov word ptr [ebp + 02Ch], cx
push edx
loc_5637f5:
mov ecx, dword ptr ds:[unk_b7cd7c]
imul ecx, ecx, 02Ch
add ecx, offset unk_b9b250
mov bl, 1
call near ptr sub_40fc80
inc dword ptr ds:[unk_b7cd7c]
jmp short loc_563815
loc_563813:
xor bl, bl
loc_563815:
fild dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b1c]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
jmp near ptr loc_5636f1
loc_56382c:
mov eax, dword ptr ds:[unk_b7cd7c]
pop edi
pop esi
test eax, eax
pop ebp
setg al
pop ebx
add esp, 054h
ret
db 090h,090h
.text ends
end
