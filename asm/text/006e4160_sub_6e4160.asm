.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern _Pi:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern _ZN7CObjectC2Eib:near
extern _ZN7CObjectnwEj:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _eh_handler_6e4160:near
extern _rand:near
extern _twoPi:byte
extern fOne:byte
extern unk_858b40:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858ca0:byte
extern unk_8d3698:byte
public sub_6e4160
public loc_6e419a
public loc_6e41fc
public loc_6e4206
public loc_6e423b
public loc_6e4275
public loc_6e4277
public loc_6e42db
public loc_6e42e5
public loc_6e4405
public loc_6e4408
public loc_6e442b
public loc_6e4476
public loc_6e44a6
public loc_6e44ad
public loc_6e44cc
public loc_6e44d4
public loc_6e44f3
public loc_6e44f5
.text segment byte public use32 'CODE'
sub_6e4160:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6e4160
push eax
mov dword ptr fs:[0], esp
sub esp, 044h
cmp word ptr ds:[_ZN7CObject14nNoTempObjectsE], 096h
push ebp
mov ebp, ecx
jb short loc_6e419a
xor al, al
pop ebp
mov ecx, dword ptr [esp + 044h]
mov dword ptr fs:[0], ecx
add esp, 050h
ret 014h
loc_6e419a:
push ebx
mov ebx, dword ptr [esp + 05Ch]
push esi
mov esi, ebx
imul esi, esi, 02Ch
push edi
add esi, offset unk_8d3698
mov ecx, 0Bh
lea edi, [esp + 028h]
rep movsd
mov edi, dword ptr [esp + 06Ch]
test edi, edi
mov esi, dword ptr [esp + 068h]
jne short loc_6e423b
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 030h]
fst dword ptr [esp + 06Ch]
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 074h]
fadd dword ptr ds:[unk_858ca0]
fld dword ptr [esp + 070h]
fsub dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 070h]
fcom dword ptr [esp + 070h]
fnstsw ax
test ah, 041h
jne short loc_6e41fc
fstp dword ptr [esp + 070h]
jmp short loc_6e4206
loc_6e41fc:
mov eax, dword ptr [esp + 070h]
fstp st(0)
mov dword ptr [esp + 070h], eax
loc_6e4206:
fcomp dword ptr [esp + 070h]
fnstsw ax
test ah, 5
jnp near ptr loc_6e44f3
call near ptr _rand
mov dword ptr [esp + 064h], eax
fild dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 070h]
fmul st(0), st(1)
fadd dword ptr [esp + 070h]
fstp dword ptr [esi + 8]
fstp st(0)
loc_6e423b:
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push 017Ch
mov byte ptr [ecx + 011h], 1
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 05Ch], 0
je short loc_6e4275
mov edx, dword ptr [esp + 028h]
movzx ecx, word ptr [edx]
push 0
push ecx
mov ecx, eax
call near ptr _ZN7CObjectC2Eib
jmp short loc_6e4277
loc_6e4275:
xor eax, eax
loc_6e4277:
mov dword ptr [ebp + 8], eax
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov byte ptr [edx + 011h], 0
mov eax, dword ptr [ebp + 8]
test eax, eax
mov dword ptr [esp + 05Ch], 0FFFFFFFFh
je near ptr loc_6e44f3
mov cl, byte ptr ds:[_ZN5CGame8currAreaE]
mov byte ptr [eax + 02Fh], cl
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx + 010h]
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 01Ch], 0100000h
mov eax, dword ptr [ebp + 8]
and dword ptr [eax + 040h], 0FFFFFFFDh
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 01Ch]
and ecx, 0FFFFFFFEh
cmp ebx, 3
mov dword ptr [eax + 01Ch], ecx
mov eax, dword ptr [ebp + 8]
mov byte ptr [eax + 013Ch], 5
je short loc_6e42db
cmp ebx, 4
jne short loc_6e42e5
loc_6e42db:
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 01Ch], 04000h
loc_6e42e5:
mov byte ptr [ebp + 0Ch], bl
xor ebx, ebx
cmp edi, ebx
mov dword ptr [ebp + 01Ch], edi
mov byte ptr [ebp + 0Dh], 0
je near ptr loc_6e442b
call near ptr _rand
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 010h]
call near ptr _rand
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c7c]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 018h]
call near ptr _rand
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
lea ecx, [ebp + 020h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 038h]
fmulp st(1), st(0)
fadd dword ptr [esp + 038h]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fadd dword ptr [esi]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fadd dword ptr [esi + 8]
fstp dword ptr [esp + 018h]
fld dword ptr [esi]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
mov eax, dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
lea eax, [esp + 010h]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [ebp + 8]
push eax
call near ptr CPlaceable__SetPositionVector
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx + 014h]
cmp eax, ebx
je short loc_6e4405
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_6e4408
loc_6e4405:
fld dword ptr [ecx + 010h]
loc_6e4408:
fstp dword ptr [ebp + 02Ch]
mov ecx, dword ptr [edi + 014h]
mov dword ptr [esp + 064h], ecx
call near ptr _rand
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 064h]
jmp short loc_6e4476
loc_6e442b:
mov ecx, dword ptr [ebp + 8]
push esi
mov dword ptr [ebp + 028h], ebx
mov dword ptr [ebp + 024h], ebx
mov dword ptr [ebp + 020h], ebx
call near ptr CPlaceable__SetPositionVector
call near ptr _rand
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[_twoPi]
fsub dword ptr ds:[_Pi]
fstp dword ptr [ebp + 02Ch]
call near ptr _rand
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 044h]
loc_6e4476:
fsub dword ptr [esp + 040h]
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 02Ch]
mov byte ptr [ebp + 0Eh], 0
fmulp st(1), st(0)
mov byte ptr [ebp + 030h], 1
mov dword ptr [esp + 070h], edx
fadd dword ptr [esp + 040h]
fstp dword ptr [ebp + 014h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_6e44a6
mov eax, edx
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_6e44ad
loc_6e44a6:
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 010h], ecx
loc_6e44ad:
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx + 018h]
cmp eax, ebx
je short loc_6e44d4
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edx + 014h]
add eax, 010h
cmp ecx, ebx
push eax
je short loc_6e44cc
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_6e44d4
loc_6e44cc:
lea ecx, [edx + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_6e44d4:
mov ecx, dword ptr [ebp + 8]
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov edx, dword ptr [ebp + 8]
push edx
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
inc word ptr ds:[_ZN7CObject14nNoTempObjectsE]
mov al, 1
jmp short loc_6e44f5
loc_6e44f3:
xor al, al
loc_6e44f5:
mov ecx, dword ptr [esp + 054h]
pop edi
pop esi
pop ebx
pop ebp
mov dword ptr fs:[0], ecx
add esp, 050h
ret 014h
db 090h,090h,090h,090h,090h,090h
.text ends
end
