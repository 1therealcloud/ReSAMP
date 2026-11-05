.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern EmptyNodeAddress:byte
extern ThePaths:byte
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:near
extern __ftol2:near
extern _rand:near
extern _srand:near
extern sub_41b950:near
extern sub_43c710:near
extern sub_44db00:near
extern unk_858c48:byte
extern unk_858c4c:byte
extern unk_858c50:byte
extern unk_858c58:byte
extern unk_858fb4:byte
extern unk_96f854:byte
extern unk_96f974:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
public _ZN8CCarCtrl24PickNextNodeToFollowPathEP8CVehicle
public loc_427763
public loc_42778d
public loc_427790
public loc_42783a
public loc_42785e
public loc_427864
public loc_42786e
public loc_427914
public loc_42793b
public loc_42793e
public loc_42798f
public loc_4279be
public loc_4279e8
public loc_427c94
public loc_427c96
public loc_427c9c
public loc_427cb1
public loc_427cc0
public loc_427cc2
public loc_427cc8
public loc_427cdb
public loc_427cf3
public loc_427f7b
public loc_427fc7
.text segment byte public use32 'CODE'
_ZN8CCarCtrl24PickNextNodeToFollowPathEP8CVehicle:
sub esp, 038h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 048h]
mov ax, word ptr [esi + 045Eh]
test ax, ax
push edi
je short loc_427763
movzx eax, ax
push eax
call near ptr _srand
add esp, 4
loc_427763:
cmp word ptr [esi + 0418h], 0
mov ecx, dword ptr [esi + 0394h]
lea ebx, [esi + 0418h]
mov dword ptr [esp + 04Ch], ecx
jg near ptr loc_42786e
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_42778d
add eax, 030h
jmp short loc_427790
loc_42778d:
lea eax, [esi + 4]
loc_427790:
cmp word ptr [esi + 022h], 021Bh
mov ecx, dword ptr ds:[EmptyNodeAddress]
push 0
sete dl
lea edi, [esi + 03F8h]
push edx
push ecx
xor edx, edx
mov dl, byte ptr [esi + 03DBh]
shr dl, 6
lea ecx, [esi + 03ECh]
mov ebp, dword ptr [ecx]
and edx, 0FFFFFF01h
push edx
push 0497423FEh
push 0
push 0497423FEh
push 0
push 8
push ebx
push edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 0394h]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
push 0
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
cmp word ptr [ebx], 2
jl short loc_427864
mov cx, word ptr [esi + 0394h]
cmp cx, word ptr [edi]
jne short loc_42783a
mov dx, word ptr [esi + 0396h]
cmp dx, word ptr [edi + 2]
jne short loc_42783a
lea ecx, [esi + 0390h]
call near ptr sub_41b950
loc_42783a:
mov ax, word ptr [esi + 0394h]
cmp ax, word ptr [edi]
jne short loc_42785e
mov cx, word ptr [esi + 0396h]
cmp cx, word ptr [edi + 2]
jne short loc_42785e
lea ecx, [esi + 0390h]
call near ptr sub_41b950
loc_42785e:
cmp word ptr [ebx], 1
jge short loc_42786e
loc_427864:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_42786e:
mov ecx, dword ptr [esi + 03F8h]
mov eax, dword ptr [esi + 0394h]
mov edx, dword ptr [esi + 0390h]
lea edi, [esi + 0390h]
mov dword ptr [esi + 0394h], ecx
mov ecx, edi
mov dword ptr [esi + 0398h], edx
mov dword ptr [edi], eax
call near ptr sub_41b950
mov edx, dword ptr [esi + 03A0h]
mov ax, word ptr [esi + 03A4h]
mov ebx, dword ptr [esi + 039Ch]
mov cx, word ptr [esi + 03A6h]
mov word ptr [esi + 03A8h], ax
mov al, byte ptr [esi + 03B6h]
add ebx, edx
mov dl, byte ptr [esi + 03B5h]
mov byte ptr [esi + 03B5h], al
mov dword ptr [esi + 039Ch], ebx
mov ebx, dword ptr [edi]
mov eax, ebx
mov byte ptr [esi + 03B4h], dl
movzx edx, ax
mov dword ptr [esp + 010h], eax
shr eax, 010h
imul eax, eax, 01Ch
mov word ptr [esi + 03A4h], cx
mov cl, byte ptr [esi + 03B8h]
mov byte ptr [esi + 03B7h], cl
mov edx, dword ptr [edx*4 + unk_96f854]
movsx ebp, word ptr [edx + eax*1 + 010h]
movzx eax, bx
xor ecx, ecx
shl eax, 2
loc_427914:
mov edx, dword ptr [eax + unk_96fa94]
movsx edi, cx
add edi, ebp
lea edx, [edx + edi*4]
mov di, word ptr [esi + 0394h]
cmp word ptr [edx], di
jne short loc_42793b
mov dx, word ptr [edx + 2]
cmp dx, word ptr [esi + 0396h]
je short loc_42793e
loc_42793b:
inc ecx
jmp short loc_427914
loc_42793e:
mov eax, dword ptr [eax + unk_96fdf4]
mov edi, ebx
shr edi, 010h
imul edi, edi, 01Ch
movzx edx, bx
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + edi*1 + 010h]
movsx ecx, cx
add edx, ecx
mov cx, word ptr [eax + edx*2]
mov word ptr [esi + 03A6h], cx
mov ax, word ptr [esi + 0394h]
mov ecx, dword ptr [esp + 04Ch]
cmp cx, ax
mov dword ptr [esp + 010h], ebx
jb short loc_42798f
jne short loc_4279be
mov dx, word ptr [esp + 04Eh]
cmp dx, word ptr [esi + 0396h]
jae short loc_4279be
loc_42798f:
mov ax, word ptr [esi + 03A6h]
movzx ecx, ax
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr edx, 0Ah
mov byte ptr [esi + 03B6h], 0FFh
mov edx, dword ptr [edx*4 + unk_96f974]
mov cl, byte ptr [edx + ecx*1 + 0Bh]
shr cl, 3
jmp short loc_4279e8
loc_4279be:
mov ax, word ptr [esi + 03A6h]
movzx ecx, ax
mov edx, ecx
and ecx, 03FFh
shr edx, 0Ah
imul ecx, ecx, 0Eh
mov byte ptr [esi + 03B6h], 1
mov edx, dword ptr [edx*4 + unk_96f974]
mov cl, byte ptr [edx + ecx*1 + 0Bh]
loc_4279e8:
mov bx, word ptr [esi + 03A4h]
movsx edi, byte ptr [esi + 03B5h]
and cl, 7
movzx dx, cl
mov dword ptr [esp + 010h], edi
movzx ecx, bx
fild dword ptr [esp + 010h]
mov edi, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx ecx, byte ptr [edi + ecx*1 + 8]
mov dword ptr [esp + 010h], ecx
movzx ecx, bx
fild dword ptr [esp + 010h]
mov edi, ecx
fmul dword ptr ds:[unk_858c58]
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx ecx, byte ptr [edi + ecx*1 + 9]
movsx edi, byte ptr [esi + 03B6h]
mov dword ptr [esp + 010h], ecx
movzx ecx, ax
fmul st(0), st(1)
mov dword ptr [esp + 04Ch], edx
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edi
mov edi, ecx
and ecx, 03FFh
fmul dword ptr ds:[unk_858c58]
imul ecx, ecx, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx ecx, byte ptr [edi + ecx*1 + 8]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
movzx ecx, ax
mov edi, ecx
and ecx, 03FFh
fmul dword ptr ds:[unk_858c58]
imul ecx, ecx, 0Eh
shr edi, 0Ah
test dx, dx
mov edi, dword ptr [edi*4 + unk_96f974]
movsx ecx, byte ptr [edi + ecx*1 + 9]
mov dword ptr [esp + 010h], ecx
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
jl near ptr loc_427cc8
movzx ebp, ax
movzx edi, ax
movzx ecx, ax
movzx eax, ax
mov dword ptr [esp + 018h], ebp
movzx ebp, word ptr [esi + 03A4h]
mov dword ptr [esp + 01Ch], ebp
movzx ebp, word ptr [esi + 03A4h]
mov dword ptr [esp + 014h], ebp
mov ebp, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1 + 2]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 014h]
mov ebp, eax
fild dword ptr [esp + 010h]
and eax, 03FFh
imul eax, eax, 0Eh
fmul dword ptr ds:[unk_858c48]
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1 + 2]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 018h]
mov ebp, eax
and eax, 03FFh
fild dword ptr [esp + 014h]
imul eax, eax, 0Eh
fmul dword ptr ds:[unk_858c48]
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1 + 2]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 01Ch]
mov ebp, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1 + 2]
mov dword ptr [esp + 01Ch], eax
mov eax, edi
and edi, 03FFh
imul edi, edi, 0Eh
shr eax, 0Ah
mov eax, dword ptr [eax*4 + unk_96f974]
movsx eax, word ptr [eax + edi*1]
fsubp st(1), st(0)
movzx edx, bx
fild dword ptr [esp + 018h]
movzx ebx, bx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
mov eax, ebx
shr eax, 0Ah
fmul dword ptr ds:[unk_858c48]
mov eax, dword ptr [eax*4 + unk_96f974]
and ebx, 03FFh
imul ebx, ebx, 0Eh
movsx eax, word ptr [eax + ebx*1]
fsubp st(1), st(0)
fmulp st(1), st(0)
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
mov eax, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr eax, 0Ah
mov eax, dword ptr [eax*4 + unk_96f974]
movsx ecx, word ptr [eax + ecx*1]
mov eax, edx
and edx, 03FFh
imul edx, edx, 0Eh
shr eax, 0Ah
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [eax*4 + unk_96f974]
movsx edx, word ptr [ecx + edx*1]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fb4]
fnstsw ax
test ah, 041h
jne short loc_427c9c
call near ptr _rand
test ah, 6
jne short loc_427c9c
call near ptr _rand
cmp eax, 03FFFh
mov al, byte ptr [esi + 03B8h]
jge short loc_427c94
inc al
jmp short loc_427c96
loc_427c94:
dec al
loc_427c96:
mov byte ptr [esi + 03B8h], al
loc_427c9c:
mov edx, dword ptr [esp + 04Ch]
movsx eax, byte ptr [esi + 03B8h]
movsx ecx, dx
dec ecx
cmp eax, ecx
jl short loc_427cb1
mov eax, ecx
loc_427cb1:
test al, al
mov byte ptr [esi + 03B8h], al
jle short loc_427cc0
movsx eax, al
jmp short loc_427cc2
loc_427cc0:
xor eax, eax
loc_427cc2:
mov byte ptr [esi + 03B8h], al
loc_427cc8:
mov al, byte ptr [esi + 03DBh]
test al, 8
je short loc_427cdb
mov byte ptr [esi + 03B8h], 0
jmp short loc_427cf3
loc_427cdb:
test al, 010h
je short loc_427cf3
movsx ecx, dx
dec ecx
xor eax, eax
test ecx, ecx
setl al
dec eax
and eax, ecx
mov byte ptr [esi + 03B8h], al
loc_427cf3:
movzx ecx, word ptr [esi + 03A4h]
mov eax, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr eax, 0Ah
add ecx, dword ptr [eax*4 + unk_96f974]
call near ptr sub_44db00
movsx ecx, byte ptr [esi + 03B7h]
mov dword ptr [esp + 04Ch], ecx
movzx ecx, word ptr [esi + 03A6h]
fiadd dword ptr [esp + 04Ch]
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr edx, 0Ah
fmul dword ptr ds:[unk_858c50]
mov eax, dword ptr [edx*4 + unk_96f974]
add ecx, eax
fstp dword ptr [esp + 04Ch]
call near ptr sub_44db00
movsx eax, byte ptr [esi + 03B8h]
mov cx, word ptr [esi + 03A6h]
mov dword ptr [esp + 01Ch], eax
movzx eax, cx
fiadd dword ptr [esp + 01Ch]
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
mov dword ptr [esp + 01Ch], eax
mov di, word ptr [esi + 03A4h]
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1]
mov dword ptr [esp + 038h], 0
fmul dword ptr ds:[unk_858c50]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fld st(1)
fmul dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
movzx eax, di
fsubp st(1), st(0)
mov edx, eax
fild dword ptr [esp + 020h]
and eax, 03FFh
imul eax, eax, 0Eh
fmul dword ptr ds:[unk_858c48]
fxch st(2)
fmul dword ptr [esp + 024h]
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
faddp st(2), st(0)
fxch st(1)
fstp dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
movsx eax, word ptr [edx + eax*1 + 2]
mov dword ptr [esp + 024h], eax
movzx eax, di
fild dword ptr [esp + 024h]
mov edx, eax
shr edx, 0Ah
fmul dword ptr ds:[unk_858c48]
mov edx, dword ptr [edx*4 + unk_96f974]
fld dword ptr [esp + 04Ch]
and eax, 03FFh
fmul dword ptr [esp + 028h]
imul eax, eax, 0Eh
fsubp st(1), st(0)
movsx eax, word ptr [edx + eax*1]
movsx edx, byte ptr [esi + 03B6h]
movsx ebx, byte ptr [esi + 03B5h]
mov dword ptr [esp + 028h], eax
movzx eax, cx
fild dword ptr [esp + 028h]
movzx ecx, cx
fmul dword ptr ds:[unk_858c48]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 02Ch]
mov dword ptr [esp + 04Ch], edx
mov dword ptr [esp + 044h], 0
movzx edx, di
faddp st(1), st(0)
sub esp, 010h
movzx edi, di
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 050h]
fild dword ptr [esp + 05Ch]
mov dword ptr [esp + 05Ch], ebx
fild dword ptr [esp + 05Ch]
mov ebx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx eax, byte ptr [ebx + eax*1 + 9]
mov dword ptr [esp + 05Ch], eax
mov eax, ecx
fild dword ptr [esp + 05Ch]
and ecx, 03FFh
imul ecx, ecx, 0Eh
fmul dword ptr ds:[unk_858c58]
shr eax, 0Ah
mov eax, dword ptr [eax*4 + unk_96f974]
movsx ecx, byte ptr [eax + ecx*1 + 8]
mov eax, edx
and edx, 03FFh
fmul st(0), st(2)
mov dword ptr [esp + 05Ch], ecx
imul edx, edx, 0Eh
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858c58]
shr eax, 0Ah
mov ecx, dword ptr [eax*4 + unk_96f974]
movsx edx, byte ptr [ecx + edx*1 + 9]
mov eax, edi
fmul st(0), st(2)
mov dword ptr [esp + 05Ch], edx
and edi, 03FFh
imul edi, edi, 0Eh
fstp dword ptr [esp + 8]
fild dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858c58]
shr eax, 0Ah
mov ecx, dword ptr [eax*4 + unk_96f974]
movsx edx, byte ptr [ecx + edi*1 + 8]
mov dword ptr [esp + 05Ch], edx
fmul st(0), st(1)
lea eax, [esp + 040h]
lea ecx, [esp + 04Ch]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp]
push eax
push ecx
fstp st(0)
fstp st(0)
call near ptr sub_43c710
fld dword ptr ds:[unk_858c4c]
add esp, 018h
fdiv dword ptr [esi + 03C8h]
fmulp st(1), st(0)
call near ptr __ftol2
cmp eax, 0Ah
mov dword ptr [esi + 03A0h], eax
jg short loc_427f7b
mov eax, 0Ah
loc_427f7b:
mov dword ptr [esi + 03A0h], eax
mov eax, dword ptr [esi + 0394h]
movzx edx, ax
mov ecx, dword ptr [edx*4 + unk_96f854]
test ecx, ecx
je short loc_427fc7
mov dword ptr [esp + 04Ch], eax
mov ecx, dword ptr [esp + 04Ch]
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx eax, ax
mov edx, dword ptr [eax*4 + unk_96f854]
mov al, byte ptr [edx + ecx*1 + 01Ah]
and al, 0F0h
cmp al, 020h
jne short loc_427fc7
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
mov byte ptr [esi + 03BAh], 02Dh
loc_427fc7:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
