.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN17InteriorManager_c28HasInteriorHadStealDataSetupEP10Interior_c:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6List_c10RemoveHeadEv:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c11GetNumItemsEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZN7CMatrix8SetUnityEv:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CObjectC2Eib:near
extern _ZN7CObjectnwEj:near
extern _ZmlRK7CMatrixS1_:near
extern __ftol2:near
extern _eh_handler_5934e0:near
extern g_interiorMan:byte
extern sub_5982f0:near
extern unk_858b8c:byte
extern unk_8595ec:byte
extern unk_bad3ec:byte
extern unk_bb3a18:byte
extern unk_bb3a1c:byte
extern unk_bb3a20:byte
extern unk_bb3a24:byte
extern unk_bb3a28:byte
extern unk_bb3a34:byte
public _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff
public loc_5936a2
public loc_5936a4
public loc_5937a9
public loc_5937bf
public loc_5937f7
public loc_5937f9
public loc_593814
public loc_59388a
public loc_5938cd
.text segment byte public use32 'CODE'
_ZN10Interior_c11PlaceObjectEhP11Furniture_cffff:
push -1
push offset _eh_handler_5934e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 013Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 0158h]
movzx eax, word ptr [ebp + 8]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 4]
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edi + 014h]
mov dword ptr [esp + 020h], ecx
movzx ecx, byte ptr [eax + 2]
neg ecx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 010h]
movzx edx, byte ptr [eax + 3]
fmul dword ptr ds:[unk_858b8c]
movzx eax, byte ptr [eax + 4]
neg edx
fadd dword ptr [esp + 0164h]
mov dword ptr [esp + 010h], edx
neg eax
mov ecx, offset unk_bad3ec
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 0168h]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 016Ch]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN6List_c11GetNumItemsEv
test eax, eax
jle near ptr loc_5937f7
xor ebx, ebx
push ebx
lea ecx, [edi + 018h]
push ecx
lea ecx, [esp + 0C4h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov dword ptr [esp + 0154h], ebx
mov dword ptr [esp + 06Ch], ebx
mov dword ptr [esp + 070h], ebx
mov dword ptr [esp + 0B4h], ebx
mov dword ptr [esp + 0B8h], ebx
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 0154h], 2
call near ptr _ZN7CMatrix8SetUnityEv
fld dword ptr [esp + 0170h]
fmul dword ptr ds:[unk_8595ec]
push ecx
lea ecx, [esp + 030h]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix7RotateZEf
fld dword ptr [esp + 05Ch]
lea edx, [esp + 02Ch]
fadd dword ptr [esp + 014h]
push edx
lea eax, [esp + 0C0h]
push eax
fstp dword ptr [esp + 064h]
lea ecx, [esp + 010Ch]
fld dword ptr [esp + 068h]
push ecx
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 070h]
call near ptr _ZmlRK7CMatrixS1_
add esp, 0Ch
push eax
lea ecx, [esp + 078h]
mov byte ptr [esp + 0158h], 3
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 0104h]
mov byte ptr [esp + 0154h], 2
call near ptr _ZN7CMatrixD2Ev
mov ecx, offset unk_bad3ec
call near ptr _ZN6List_c10RemoveHeadEv
mov esi, eax
cmp esi, ebx
je near ptr loc_5937bf
push 017Ch
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov byte ptr [esp + 0154h], 4
je short loc_5936a2
movzx edx, word ptr [ebp + 8]
push ebx
push edx
mov ecx, eax
call near ptr _ZN7CObjectC2Eib
jmp short loc_5936a4
loc_5936a2:
xor eax, eax
loc_5936a4:
lea ecx, [esp + 074h]
push ecx
mov ecx, eax
mov byte ptr [esp + 0158h], 2
mov dword ptr [esi + 8], eax
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
mov al, byte ptr [edi + 010h]
mov ecx, dword ptr [esi + 8]
mov byte ptr [ecx + 02Fh], al
mov eax, dword ptr [esi + 8]
or dword ptr [eax + 01Ch], 010000h
mov edx, dword ptr [esi + 8]
mov byte ptr [edx + 013Ch], 5
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr _ZN6CWorld3AddEP7CEntity
fld dword ptr [esp + 0168h]
add esp, 4
call near ptr __ftol2
fld dword ptr [esp + 0168h]
mov word ptr [esi + 0Ch], ax
call near ptr __ftol2
lea ebp, [edi + 05Ch]
push esi
mov ecx, ebp
mov word ptr [esi + 0Eh], ax
call near ptr _ZN6List_c7AddItemEP10ListItem_c
cmp byte ptr [esp + 015Ch], bl
je near ptr loc_5938cd
mov eax, dword ptr [esi + 8]
or dword ptr [eax + 0140h], 02000h
push edi
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c28HasInteriorHadStealDataSetupEP10Interior_c
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_593814
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 016Ch]
mov dword ptr [edx + 8], eax
movzx edx, word ptr [ecx + 8]
mov eax, dword ptr [edi + 8]
push edx
push eax
mov ecx, offset g_interiorMan
call near ptr sub_5982f0
cmp eax, ebx
jl near ptr loc_59388a
imul eax, eax, 01Ch
cmp byte ptr [eax + unk_bb3a34], bl
je near ptr loc_59388a
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 8]
add esp, 4
cmp ecx, ebx
je short loc_5937a9
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5937a9:
push esi
mov ecx, ebp
mov dword ptr [esi + 8], ebx
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset unk_bad3ec
call near ptr _ZN6List_c7AddItemEP10ListItem_c
loc_5937bf:
lea ecx, [esp + 074h]
mov byte ptr [esp + 0154h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 0154h], bl
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0BCh]
mov dword ptr [esp + 0154h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_5937f7:
xor eax, eax
loc_5937f9:
mov ecx, dword ptr [esp + 014Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0148h
ret 018h
loc_593814:
mov eax, dword ptr ds:[unk_bb3a18]
mov ecx, dword ptr [esi + 8]
imul eax, eax, 01Ch
mov edx, dword ptr [esp + 0160h]
mov dword ptr [eax + unk_bb3a1c], ecx
mov ecx, dword ptr ds:[unk_bb3a18]
movzx eax, word ptr [edx + 8]
imul ecx, ecx, 01Ch
mov dword ptr [ecx + unk_bb3a20], eax
mov edx, dword ptr ds:[unk_bb3a18]
mov eax, dword ptr [edi + 8]
imul edx, edx, 01Ch
mov dword ptr [edx + unk_bb3a24], eax
mov ecx, dword ptr ds:[unk_bb3a18]
mov edx, dword ptr [esp + 014h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [esp + 018h]
add ecx, offset unk_bb3a28
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov eax, dword ptr ds:[unk_bb3a18]
imul eax, eax, 01Ch
mov byte ptr [eax + unk_bb3a34], bl
inc dword ptr ds:[unk_bb3a18]
jmp short loc_5938cd
loc_59388a:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 016Ch]
mov dword ptr [ecx + 8], edx
movzx ecx, word ptr [eax + 8]
mov edx, dword ptr [edi + 8]
push ecx
push edx
mov ecx, offset g_interiorMan
call near ptr sub_5982f0
cmp eax, ebx
jl short loc_5938cd
mov ecx, dword ptr [esi + 8]
imul eax, eax, 01Ch
mov dword ptr [eax + unk_bb3a1c], ecx
loc_5938cd:
mov esi, dword ptr [esi + 8]
lea ecx, [esp + 074h]
mov byte ptr [esp + 0154h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 0154h], bl
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0BCh]
mov dword ptr [esp + 0154h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, esi
jmp near ptr loc_5937f9
db 090h
.text ends
end
