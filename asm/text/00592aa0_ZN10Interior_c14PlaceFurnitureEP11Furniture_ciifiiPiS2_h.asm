.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6List_c10RemoveHeadEv:near
extern _ZN6List_c11GetNumItemsEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZN7CMatrix8SetUnityEv:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CBuildingC2Ev:near
extern _ZN9CBuildingnwEj:near
extern _ZmlRK7CMatrixS1_:near
extern _eh_handler_592aa0:near
extern random:near
extern sub_591680:near
extern unk_858b8c:byte
extern unk_858fe4:byte
extern unk_8595ec:byte
extern unk_bad3ec:byte
public _ZN10Interior_c14PlaceFurnitureEP11Furniture_ciifiiPiS2_h
public loc_592b05
public loc_592b24
public loc_592b66
public loc_592d26
public loc_592d2f
public loc_592d9c
public loc_592db1
public loc_592dbf
public loc_592e29
public loc_592e7a
public loc_592eb5
public loc_592f64
public loc_592f66
public loc_593006
public loc_593022
public loc_593029
public loc_593096
public loc_5930e2
public loc_5930f6
.text segment byte public use32 'CODE'
_ZN10Interior_c14PlaceFurnitureEP11Furniture_ciifiiPiS2_h:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_592aa0
push eax
mov dword ptr fs:[0], esp
sub esp, 02A8h
push ebx
push ebp
push esi
mov ebp, ecx
push edi
mov ecx, offset unk_bad3ec
call near ptr _ZN6List_c11GetNumItemsEv
xor ebx, ebx
test eax, eax
jle near ptr loc_5930e2
mov eax, dword ptr [esp + 02DCh]
cmp eax, 1
je short loc_592b05
cmp eax, 3
je short loc_592b05
mov edi, dword ptr [esp + 02C8h]
movzx eax, byte ptr [edi + 0Ch]
mov esi, eax
mov dword ptr [esp + 018h], eax
movzx eax, byte ptr [edi + 0Dh]
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 010h], eax
jmp short loc_592b24
loc_592b05:
mov edi, dword ptr [esp + 02C8h]
movzx eax, byte ptr [edi + 0Dh]
mov dword ptr [esp + 020h], eax
mov esi, dword ptr [esp + 020h]
mov dword ptr [esp + 010h], eax
movzx eax, byte ptr [edi + 0Ch]
mov dword ptr [esp + 018h], eax
loc_592b24:
mov dword ptr [esp + 01Ch], eax
cmp dword ptr [esp + 02D8h], 1
jne short loc_592b66
cmp byte ptr [esp + 02E8h], bl
jne short loc_592b66
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 02D0h]
xor eax, eax
mov al, byte ptr [edi + 010h]
push eax
mov eax, dword ptr [esp + 02D0h]
push ecx
push esi
push edx
push eax
mov ecx, ebp
call near ptr sub_591680
test al, al
je near ptr loc_5930e2
loc_592b66:
mov dword ptr [esp + 0B8h], ebx
mov dword ptr [esp + 0BCh], ebx
cmp byte ptr [edi + 013h], bl
mov dword ptr [esp + 02C0h], ebx
jbe near ptr loc_592d26
fild dword ptr [esp + 010h]
mov dword ptr [esp + 0190h], ebx
mov dword ptr [esp + 0194h], ebx
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 01D8h], ebx
mov dword ptr [esp + 01DCh], ebx
mov dword ptr [esp + 0148h], ebx
mov dword ptr [esp + 014Ch], ebx
lea ecx, [esp + 0150h]
mov byte ptr [esp + 02C0h], 3
call near ptr _ZN7CMatrix8SetUnityEv
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 024h]
push ebx
push ecx
push edx
lea ecx, [esp + 015Ch]
call near ptr _ZN7CMatrix12SetTranslateEfff
lea ecx, [esp + 0198h]
call near ptr _ZN7CMatrix8SetUnityEv
movzx eax, byte ptr [edi + 013h]
push eax
neg eax
push eax
call near ptr random
mov dword ptr [esp + 020h], eax
add esp, 4
fild dword ptr [esp + 01Ch]
lea ecx, [esp + 019Ch]
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix7RotateZEf
lea ecx, [esp + 0108h]
call near ptr _ZN7CMatrix8SetUnityEv
fld dword ptr [esp + 010h]
fchs
push ebx
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
mov eax, dword ptr [esp + 014h]
fchs
push eax
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
push ecx
lea ecx, [esp + 0114h]
call near ptr _ZN7CMatrix12SetTranslateEfff
lea edx, [esp + 0198h]
push edx
lea eax, [esp + 010Ch]
push eax
lea ecx, [esp + 0278h]
push ecx
call near ptr _ZmlRK7CMatrixS1_
lea edx, [esp + 015Ch]
push edx
push eax
lea eax, [esp + 023Ch]
push eax
mov byte ptr [esp + 02D8h], 4
call near ptr _ZmlRK7CMatrixS1_
add esp, 018h
push eax
lea ecx, [esp + 07Ch]
mov byte ptr [esp + 02C4h], 5
call near ptr _ZN7CMatrixaSERKS_
mov byte ptr [esp + 02C0h], 4
lea ecx, [esp + 0228h]
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0270h]
mov byte ptr [esp + 02C0h], 3
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0108h]
mov byte ptr [esp + 02C0h], 2
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0198h]
mov byte ptr [esp + 02C0h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0150h]
mov byte ptr [esp + 02C0h], bl
call near ptr _ZN7CMatrixD2Ev
jmp short loc_592d2f
loc_592d26:
lea ecx, [esp + 078h]
call near ptr _ZN7CMatrix8SetUnityEv
loc_592d2f:
push ebx
lea ecx, [ebp + 018h]
push ecx
lea ecx, [esp + 01E8h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov dword ptr [esp + 070h], ebx
mov dword ptr [esp + 074h], ebx
mov dword ptr [esp + 0100h], ebx
mov dword ptr [esp + 0104h], ebx
lea ecx, [esp + 030h]
mov byte ptr [esp + 02C0h], 8
call near ptr _ZN7CMatrix8SetUnityEv
fild dword ptr [esp + 02DCh]
push ecx
lea ecx, [esp + 034h]
fmul dword ptr ds:[unk_858fe4]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix7RotateZEf
mov eax, dword ptr [esp + 02DCh]
cmp eax, 1
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 018h], ebx
jne short loc_592d9c
dec esi
mov dword ptr [esp + 010h], esi
jmp short loc_592dbf
loc_592d9c:
cmp eax, 2
jne short loc_592db1
mov edx, dword ptr [esp + 01Ch]
dec esi
dec edx
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 018h], edx
jmp short loc_592dbf
loc_592db1:
cmp eax, 3
jne short loc_592dbf
mov eax, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esp + 018h], eax
loc_592dbf:
mov eax, dword ptr [esp + 02D8h]
cmp eax, 1
je short loc_592e29
cmp eax, 2
je short loc_592e29
cmp eax, ebx
jne near ptr loc_592eb5
mov eax, dword ptr [ebp + 014h]
movzx ecx, byte ptr [eax + 4]
movzx edx, byte ptr [eax + 3]
movzx eax, byte ptr [eax + 2]
mov dword ptr [esp + 014h], ecx
neg edx
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
neg eax
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [esp + 02D4h]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[unk_858b8c]
fiadd dword ptr [esp + 018h]
fiadd dword ptr [esp + 02D0h]
fadd dword ptr ds:[unk_858b8c]
fild dword ptr [esp + 014h]
jmp short loc_592e7a
loc_592e29:
mov eax, dword ptr [ebp + 014h]
movzx ecx, byte ptr [eax + 4]
movzx edx, byte ptr [eax + 3]
movzx eax, byte ptr [eax + 2]
neg ecx
mov dword ptr [esp + 014h], ecx
neg edx
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
neg eax
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 02D4h]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[unk_858b8c]
fiadd dword ptr [esp + 018h]
fiadd dword ptr [esp + 02D0h]
fadd dword ptr ds:[unk_858b8c]
fild dword ptr [esp + 014h]
loc_592e7a:
fmul dword ptr ds:[unk_858b8c]
fiadd dword ptr [esp + 010h]
fiadd dword ptr [esp + 02CCh]
fadd dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 060h]
fadd st(0), st(1)
fstp dword ptr [esp + 060h]
fstp st(0)
fld dword ptr [esp + 064h]
fadd st(0), st(1)
fstp dword ptr [esp + 064h]
fstp st(0)
fld dword ptr [esp + 068h]
fadd st(0), st(1)
fstp dword ptr [esp + 068h]
fstp st(0)
loc_592eb5:
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 01E4h]
push edx
lea eax, [esp + 0230h]
push eax
call near ptr _ZmlRK7CMatrixS1_
lea ecx, [esp + 084h]
push ecx
push eax
lea edx, [esp + 0284h]
push edx
mov byte ptr [esp + 02D8h], 9
call near ptr _ZmlRK7CMatrixS1_
add esp, 018h
push eax
lea ecx, [esp + 0C4h]
mov byte ptr [esp + 02C4h], 0Ah
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 0270h]
mov byte ptr [esp + 02C0h], 9
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0228h]
mov byte ptr [esp + 02C0h], 8
call near ptr _ZN7CMatrixD2Ev
mov ecx, offset unk_bad3ec
call near ptr _ZN6List_c10RemoveHeadEv
mov esi, eax
cmp esi, ebx
je near ptr loc_593096
push 038h
call near ptr _ZN9CBuildingnwEj
add esp, 4
mov dword ptr [esp + 014h], eax
cmp eax, ebx
mov byte ptr [esp + 02C0h], 0Bh
je short loc_592f64
mov ecx, eax
call near ptr _ZN9CBuildingC2Ev
jmp short loc_592f66
loc_592f64:
xor eax, eax
loc_592f66:
mov dword ptr [esi + 8], eax
movzx ecx, word ptr [edi + 8]
mov edx, dword ptr [eax]
push ecx
mov ecx, eax
mov byte ptr [esp + 02C4h], 8
call dword ptr [edx + 018h]
mov ecx, dword ptr [esi + 8]
lea edx, [esp + 0C0h]
push edx
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
mov al, byte ptr [ebp + 010h]
mov ecx, dword ptr [esi + 8]
mov byte ptr [ecx + 02Fh], al
mov eax, dword ptr [esi + 8]
or dword ptr [eax + 01Ch], 010000h
mov eax, dword ptr [esi + 8]
or dword ptr [eax + 01Ch], 0400000h
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
mov cx, word ptr [esp + 02D0h]
mov dx, word ptr [esp + 02D4h]
add esp, 4
mov word ptr [esi + 0Ch], cx
push esi
lea ecx, [ebp + 05Ch]
mov word ptr [esi + 0Eh], dx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
cmp dword ptr [esp + 02D8h], 1
jne short loc_593029
cmp byte ptr [edi + 011h], bl
push 1
je short loc_593006
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 02D4h]
push 6
push eax
mov eax, dword ptr [esp + 02D8h]
push ecx
push edx
push eax
jmp short loc_593022
loc_593006:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 02D4h]
push 5
push ecx
mov ecx, dword ptr [esp + 02D8h]
push edx
push eax
push ecx
loc_593022:
mov ecx, ebp
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_593029:
mov edx, dword ptr [esp + 02E0h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 02E4h]
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
mov esi, dword ptr [esi + 8]
lea ecx, [esp + 0C0h]
mov byte ptr [esp + 02C0h], 7
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 030h]
mov byte ptr [esp + 02C0h], 6
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 01E0h]
mov byte ptr [esp + 02C0h], bl
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 078h]
mov dword ptr [esp + 02C0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, esi
jmp short loc_5930f6
loc_593096:
lea ecx, [esp + 0C0h]
mov byte ptr [esp + 02C0h], 7
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 030h]
mov byte ptr [esp + 02C0h], 6
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 01E0h]
mov byte ptr [esp + 02C0h], bl
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 078h]
mov dword ptr [esp + 02C0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_5930e2:
mov eax, dword ptr [esp + 02E0h]
mov ecx, dword ptr [esp + 02E4h]
mov dword ptr [eax], ebx
mov dword ptr [ecx], ebx
xor eax, eax
loc_5930f6:
mov ecx, dword ptr [esp + 02B8h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 02B4h
ret 024h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
