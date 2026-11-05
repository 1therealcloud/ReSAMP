.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
extern unk_972cd0:byte
public _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
public loc_45160c
public loc_451642
public loc_45165b
public loc_451673
public loc_4516ad
public loc_4516be
public loc_4516f5
public loc_451736
public loc_451750
public loc_451771
public loc_4517a0
public loc_4517b0
public loc_4517bb
public loc_4517d0
public loc_45185a
public loc_45185e
public loc_45186a
public loc_451882
public loc_451898
public loc_4518e4
public loc_4518ea
public loc_45190d
public loc_45192e
public loc_45193a
public loc_451957
public loc_45196a
public loc_45197e
public loc_4519e9
public loc_4519fd
public loc_451a10
public loc_451a30
public loc_451a9f
public loc_451ac0
public loc_451af3
public loc_451af7
public loc_451b0c
public loc_451b19
public loc_451b30
public loc_451b5b
.text segment byte public use32 'CODE'
_ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:
push ecx
mov eax, dword ptr [esp + 03Ch]
test eax, eax
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 040h]
push esi
mov esi, ecx
push edi
mov dword ptr [esi + 03544h], 0
je short loc_45160c
db 066h,081h,038h,0FFh,0FFh ; cmp word ptr [eax], 0xffff
je short loc_45160c
mov eax, dword ptr [eax]
movzx ecx, ax
mov edx, dword ptr [esi + ecx*4 + 0804h]
test edx, edx
je short loc_45160c
mov edi, eax
jmp short loc_451642
loc_45160c:
mov edx, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 02Ch]
push 0
push edx
mov edx, dword ptr [esp + 038h]
push 0
push 0
push 0
push ebp
push ebx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [eax + 4], edx
lea edx, [esp + 074h]
mov dword ptr [eax + 8], ecx
push edx
mov ecx, esi
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov edi, dword ptr [eax]
loc_451642:
db 066h,081h,0FFh,0FFh,0FFh ; cmp di, 0xffff
mov dword ptr [esp + 04Ch], edi
jne short loc_45165b
mov eax, dword ptr [esp + 03Ch]
mov word ptr [eax], 0
jmp near ptr loc_451736
loc_45165b:
mov eax, dword ptr [esp + 028h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_451673
movzx ecx, ax
mov edx, dword ptr [esi + ecx*4 + 0804h]
test edx, edx
jne short loc_4516ad
loc_451673:
mov edx, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 01Ch]
push 0
push edx
mov edx, dword ptr [esp + 028h]
push 0
push 0
push 0
push ebp
push ebx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 4], edx
lea edx, [esp + 050h]
mov dword ptr [eax + 8], ecx
push edx
mov ecx, esi
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, dword ptr [eax]
mov dword ptr [esp + 028h], eax
loc_4516ad:
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4516be
mov eax, dword ptr [esp + 03Ch]
mov word ptr [eax], 0
jmp short loc_451736
loc_4516be:
cmp ax, di
mov cx, word ptr [esp + 02Ah]
mov dx, word ptr [esp + 04Eh]
jne short loc_4516f5
cmp cx, dx
jne short loc_4516f5
mov eax, dword ptr [esp + 044h]
test eax, eax
mov ecx, dword ptr [esp + 03Ch]
mov word ptr [ecx], 0
je near ptr loc_451b5b
mov dword ptr [eax], 0
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 04Ch
loc_4516f5:
movzx ebp, dx
movzx edx, ax
imul ebp, ebp, 01Ch
movzx eax, cx
imul eax, eax, 01Ch
movzx edi, di
mov ebx, dword ptr [esi + edi*4 + 0804h]
mov edi, dword ptr [esi + edx*4 + 0804h]
mov cl, byte ptr [ebp + ebx*1 + 017h]
mov dl, byte ptr [eax + edi*1 + 017h]
add ebp, ebx
add eax, edi
db 03Ah,0CAh ; cmp cl, dl
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 01Ch], eax
je short loc_451750
mov edx, dword ptr [esp + 03Ch]
mov word ptr [edx], 0
loc_451736:
mov eax, dword ptr [esp + 044h]
test eax, eax
je near ptr loc_451b5b
mov dword ptr [eax], 047C35000h
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 04Ch
loc_451750:
lea edx, [esi + 4]
xor eax, eax
mov ecx, 0200h
mov edi, edx
rep stosd
mov eax, dword ptr [edx]
mov dword ptr [ebp], eax
mov dword ptr [ebp + 4], edx
mov eax, dword ptr [edx]
xor ecx, ecx
cmp eax, ecx
je short loc_451771
mov dword ptr [eax + 4], ebp
loc_451771:
mov dword ptr [edx], ebp
mov word ptr [ebp + 0Eh], cx
inc dword ptr [esi + 03544h]
mov edx, dword ptr [ebp + 012h]
mov dword ptr ds:[unk_972cd0], edx
mov edx, 1
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 02Ch], ecx
mov byte ptr [esp + 060h], 0
jmp short loc_4517a0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4517a0:
mov ebx, dword ptr [esi + ecx*4 + 4]
test ebx, ebx
je near ptr loc_45197e
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4517b0:
cmp ebx, dword ptr [esp + 01Ch]
jne short loc_4517bb
mov byte ptr [esp + 060h], 1
loc_4517bb:
test byte ptr [ebx + 018h], 0Fh
mov dword ptr [esp + 04Ch], 0
jbe near ptr loc_451957
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4517d0:
movsx eax, word ptr [ebx + 010h]
movzx edi, word ptr [ebx + 012h]
mov ecx, dword ptr [esp + 04Ch]
lea edx, [ecx + eax*1]
mov eax, dword ptr [esi + edi*4 + 0A44h]
mov ebp, dword ptr [eax + edx*4]
movzx ecx, bp
mov ecx, dword ptr [esi + ecx*4 + 0804h]
test ecx, ecx
mov dword ptr [esp + 018h], ebp
je near ptr loc_45193a
mov eax, ebp
shr eax, 010h
imul eax, eax, 01Ch
add eax, ecx
mov cl, byte ptr [esp + 054h]
test cl, cl
mov byte ptr [esp + 028h], 0
je short loc_45186a
mov ecx, dword ptr [esi + edi*4 + 0DA4h]
movzx ecx, word ptr [ecx + edx*2]
mov edx, ecx
shr edx, 0Ah
cmp dword ptr [esi + edx*4 + 0804h], 0
je short loc_45186a
and ecx, 03FFh
imul ecx, ecx, 0Eh
add ecx, dword ptr [esi + edx*4 + 0924h]
cmp word ptr [ecx + 4], bp
jne short loc_45185a
mov dx, word ptr [ecx + 6]
cmp dx, word ptr [esp + 01Ah]
jne short loc_45185a
movzx ecx, byte ptr [ecx + 0Bh]
shr ecx, 3
jmp short loc_45185e
loc_45185a:
movzx ecx, byte ptr [ecx + 0Bh]
loc_45185e:
and ecx, 7
test ecx, ecx
jne short loc_45186a
mov byte ptr [esp + 028h], 1
loc_45186a:
cmp word ptr [esp + 058h], bp
jne short loc_451882
mov cx, word ptr [esp + 01Ah]
cmp word ptr [esp + 05Ah], cx
jne short loc_451882
mov byte ptr [esp + 028h], 1
loc_451882:
mov dl, byte ptr [eax + 018h]
xor dl, byte ptr [ebx + 018h]
test dl, dl
jns short loc_451898
mov cl, byte ptr [esp + 05Ch]
test cl, cl
je near ptr loc_45193a
loc_451898:
mov cl, byte ptr [esp + 028h]
test cl, cl
jne near ptr loc_45193a
mov edx, dword ptr [esi + edi*4 + 0B64h]
mov ebp, dword ptr [esp + 04Ch]
movsx ecx, word ptr [ebx + 010h]
add edx, ebp
movzx ecx, byte ptr [edx + ecx*1]
movsx edx, word ptr [ebx + 0Eh]
add ecx, edx
mov dx, word ptr [eax + 0Eh]
movsx edi, dx
cmp ecx, edi
jge short loc_45193a
cmp dx, 07FFEh
je short loc_4518ea
mov edx, dword ptr [eax + 4]
mov edi, dword ptr [eax]
mov dword ptr [edx], edi
mov edx, dword ptr [eax]
test edx, edx
je short loc_4518e4
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
loc_4518e4:
dec dword ptr [esi + 03544h]
loc_4518ea:
cmp word ptr [eax + 0Eh], 07FFEh
jne short loc_45190d
mov edx, dword ptr [esp + 048h]
cmp edx, 01388h
jge short loc_45190d
mov edi, dword ptr [eax + 012h]
mov dword ptr [edx*4 + unk_972cd0], edi
inc edx
mov dword ptr [esp + 048h], edx
loc_45190d:
mov edx, ecx
and edx, 01FFh
movsx edx, dx
mov edi, dword ptr [esi + edx*4 + 4]
lea edx, [esi + edx*4 + 4]
mov dword ptr [eax], edi
mov dword ptr [eax + 4], edx
mov edi, dword ptr [edx]
test edi, edi
je short loc_45192e
mov dword ptr [edi + 4], eax
loc_45192e:
mov dword ptr [edx], eax
mov word ptr [eax + 0Eh], cx
inc dword ptr [esi + 03544h]
loc_45193a:
mov eax, dword ptr [esp + 04Ch]
xor ecx, ecx
mov cl, byte ptr [ebx + 018h]
inc eax
mov dword ptr [esp + 04Ch], eax
and ecx, 0Fh
cmp eax, ecx
jl near ptr loc_4517d0
mov ebp, dword ptr [esp + 010h]
loc_451957:
mov eax, dword ptr [ebx]
mov edx, dword ptr [ebx + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [ebx]
test eax, eax
je short loc_45196a
mov ecx, dword ptr [ebx + 4]
mov dword ptr [eax + 4], ecx
loc_45196a:
dec dword ptr [esi + 03544h]
mov ebx, dword ptr [ebx]
test ebx, ebx
jne near ptr loc_4517b0
mov edx, dword ptr [esp + 048h]
loc_45197e:
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 03544h]
inc ecx
mov dword ptr [esp + 02Ch], ecx
and ecx, 01FFh
test eax, eax
je near ptr loc_451a9f
fild dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 041h
je near ptr loc_451a9f
cmp edx, 01356h
jge near ptr loc_451a9f
mov al, byte ptr [esp + 060h]
test al, al
je near ptr loc_4517a0
mov eax, dword ptr [esp + 044h]
test eax, eax
mov edi, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 01Ch]
mov word ptr [edi], 0
je short loc_4519e9
movsx edx, word ptr [ecx + 0Eh]
mov dword ptr [esp + 054h], edx
fild dword ptr [esp + 054h]
fstp dword ptr [eax]
loc_4519e9:
mov eax, dword ptr [esp + 038h]
test eax, eax
je short loc_4519fd
movsx edx, word ptr [edi]
mov ebx, dword ptr [ecx + 012h]
mov dword ptr [eax + edx*4], ebx
inc word ptr [edi]
loc_4519fd:
movsx eax, word ptr [edi]
cmp eax, dword ptr [esp + 040h]
jge near ptr loc_451b19
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_451a10:
cmp ecx, ebp
je near ptr loc_451b19
mov al, byte ptr [ecx + 018h]
xor edx, edx
test al, 0Fh
jbe near ptr loc_451b0c
jmp short loc_451a30
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_451a30:
movzx edi, word ptr [ecx + 012h]
movsx ebp, word ptr [ecx + 010h]
mov ebx, dword ptr [esi + edi*4 + 0A44h]
lea eax, [edx + ebp*1]
mov eax, dword ptr [ebx + eax*4]
mov dword ptr [esp + 054h], eax
movzx eax, ax
mov ebx, dword ptr [esi + eax*4 + 0804h]
test ebx, ebx
je near ptr loc_451af3
mov eax, dword ptr [esp + 054h]
mov edi, dword ptr [esi + edi*4 + 0B64h]
shr eax, 010h
imul eax, eax, 01Ch
add edi, ebp
movzx edi, byte ptr [edi + edx*1]
add eax, ebx
movsx ebx, word ptr [ecx + 0Eh]
sub ebx, edi
movsx edi, word ptr [eax + 0Eh]
cmp ebx, edi
mov edi, dword ptr [esp + 03Ch]
jne short loc_451af7
movsx edx, word ptr [edi]
mov ebx, dword ptr [esp + 038h]
mov ecx, eax
mov eax, dword ptr [eax + 012h]
mov dword ptr [ebx + edx*4], eax
inc word ptr [edi]
mov edx, 07166h
jmp short loc_451af7
loc_451a9f:
mov eax, dword ptr [esp + 03Ch]
mov word ptr [eax], 0
xor eax, eax
test edx, edx
jle near ptr loc_451b5b
jmp short loc_451ac0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
jmp short loc_451ac0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_451ac0:
mov ecx, dword ptr [eax*4 + unk_972cd0]
mov dword ptr [esp + 054h], ecx
mov edi, dword ptr [esp + 054h]
shr edi, 010h
imul edi, edi, 01Ch
movzx ecx, cx
mov ecx, dword ptr [esi + ecx*4 + 0804h]
inc eax
cmp eax, edx
mov word ptr [ecx + edi*1 + 0Eh], 07FFEh
jl short loc_451ac0
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 04Ch
loc_451af3:
mov edi, dword ptr [esp + 03Ch]
loc_451af7:
xor eax, eax
mov al, byte ptr [ecx + 018h]
inc edx
and eax, 0Fh
cmp edx, eax
jl near ptr loc_451a30
mov ebp, dword ptr [esp + 010h]
loc_451b0c:
movsx edx, word ptr [edi]
cmp edx, dword ptr [esp + 040h]
jl near ptr loc_451a10
loc_451b19:
mov edx, dword ptr [esp + 048h]
xor eax, eax
test edx, edx
jle short loc_451b5b
jmp short loc_451b30
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_451b30:
mov ecx, dword ptr [eax*4 + unk_972cd0]
mov dword ptr [esp + 054h], ecx
mov edi, dword ptr [esp + 054h]
shr edi, 010h
imul edi, edi, 01Ch
movzx ecx, cx
mov ecx, dword ptr [esi + ecx*4 + 0804h]
inc eax
cmp eax, edx
mov word ptr [ecx + edi*1 + 0Eh], 07FFEh
jl short loc_451b30
loc_451b5b:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 04Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
