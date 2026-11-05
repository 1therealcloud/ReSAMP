.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fZero:byte
extern sub_4d6910:near
extern sub_4d69a0:near
extern unk_858b3c:byte
extern unk_858b90:byte
extern unk_858ca0:byte
extern unk_85989c:byte
extern unk_859c1c:byte
extern unk_859c20:byte
public sub_45b170
public loc_45b1d2
public loc_45b1ea
public loc_45b1ed
public loc_45b227
public loc_45b23f
public loc_45b242
public loc_45b258
public loc_45b267
public loc_45b2a7
public loc_45b2bf
public loc_45b2c2
public loc_45b2fc
public loc_45b314
public loc_45b317
public loc_45b34f
public loc_45b357
public loc_45b35b
public loc_45b371
public loc_45b381
public loc_45b3d4
public loc_45b3ec
public loc_45b3ef
public loc_45b429
public loc_45b441
public loc_45b444
public loc_45b47e
public loc_45b496
public loc_45b499
public loc_45b4b3
.text segment byte public use32 'CODE'
sub_45b170:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
mov edx, dword ptr [ebp + 018h]
push esi
push edi
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 014h]
push ecx
push edx
call near ptr sub_4d6910
mov esi, dword ptr [esp + 028h]
mov edi, eax
xor ebx, ebx
add esp, 0Ch
cmp edi, ebx
je near ptr loc_45b258
mov ax, word ptr [edi + 02Ch]
fld dword ptr ds:[unk_858b90]
mov word ptr [esi], ax
fcomp dword ptr [edi + 020h]
fnstsw ax
test ah, 5
jnp short loc_45b1d2
fld dword ptr [edi + 020h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b1d2
fld dword ptr ds:[fZero]
jmp short loc_45b1ed
loc_45b1d2:
fld dword ptr ds:[unk_858b90]
fcomp dword ptr [edi + 020h]
fnstsw ax
test ah, 5
jp short loc_45b1ea
fld dword ptr ds:[unk_858b90]
jmp short loc_45b1ed
loc_45b1ea:
fld dword ptr [edi + 020h]
loc_45b1ed:
fmul dword ptr ds:[unk_859c20]
call near ptr __ftol2
fld dword ptr ds:[unk_858b3c]
mov byte ptr [esi + 2], al
fcomp dword ptr [edi + 024h]
fnstsw ax
test ah, 5
jnp short loc_45b227
fld dword ptr [edi + 024h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b227
fld dword ptr ds:[fZero]
jmp short loc_45b242
loc_45b227:
fld dword ptr ds:[unk_858b3c]
fcomp dword ptr [edi + 024h]
fnstsw ax
test ah, 5
jp short loc_45b23f
fld dword ptr ds:[unk_858b3c]
jmp short loc_45b242
loc_45b23f:
fld dword ptr [edi + 024h]
loc_45b242:
fmul dword ptr ds:[unk_85989c]
call near ptr __ftol2
mov byte ptr [esi + 3], al
mov cl, byte ptr [edi + 0Eh]
mov byte ptr [esi + 4], cl
jmp short loc_45b267
loc_45b258:
mov word ptr [esi], 3
mov byte ptr [esi + 2], bl
mov byte ptr [esi + 3], 055h
mov byte ptr [esi + 4], bl
loc_45b267:
mov edi, dword ptr [esp + 010h]
cmp edi, ebx
je near ptr loc_45b371
mov dx, word ptr [edi + 02Ch]
fld dword ptr ds:[unk_858b90]
mov word ptr [esi + 6], dx
fcomp dword ptr [edi + 020h]
fnstsw ax
test ah, 5
jnp short loc_45b2a7
fld dword ptr [edi + 020h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b2a7
fld dword ptr ds:[fZero]
jmp short loc_45b2c2
loc_45b2a7:
fld dword ptr ds:[unk_858b90]
fcomp dword ptr [edi + 020h]
fnstsw ax
test ah, 5
jp short loc_45b2bf
fld dword ptr ds:[unk_858b90]
jmp short loc_45b2c2
loc_45b2bf:
fld dword ptr [edi + 020h]
loc_45b2c2:
fmul dword ptr ds:[unk_859c20]
call near ptr __ftol2
fld dword ptr ds:[unk_858b3c]
mov byte ptr [esi + 8], al
fcomp dword ptr [edi + 024h]
fnstsw ax
test ah, 5
jnp short loc_45b2fc
fld dword ptr [edi + 024h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b2fc
fld dword ptr ds:[fZero]
jmp short loc_45b317
loc_45b2fc:
fld dword ptr ds:[unk_858b3c]
fcomp dword ptr [edi + 024h]
fnstsw ax
test ah, 5
jp short loc_45b314
fld dword ptr ds:[unk_858b3c]
jmp short loc_45b317
loc_45b314:
fld dword ptr [edi + 024h]
loc_45b317:
fmul dword ptr ds:[unk_85989c]
call near ptr __ftol2
fld dword ptr ds:[unk_858ca0]
fcomp dword ptr [esp + 018h]
mov byte ptr [esi + 9], al
fnstsw ax
test ah, 5
jnp short loc_45b34f
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_45b357
fld dword ptr ds:[fZero]
jmp short loc_45b35b
loc_45b34f:
fld dword ptr ds:[unk_858ca0]
jmp short loc_45b35b
loc_45b357:
fld dword ptr [esp + 018h]
loc_45b35b:
fmul dword ptr ds:[unk_859c1c]
call near ptr __ftol2
mov byte ptr [esi + 0Ah], al
mov al, byte ptr [edi + 0Eh]
mov byte ptr [esi + 0Bh], al
jmp short loc_45b381
loc_45b371:
mov word ptr [esi + 6], bx
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
mov byte ptr [esi + 0Ah], bl
mov byte ptr [esi + 0Bh], bl
loc_45b381:
mov ecx, dword ptr [ebp + 018h]
push ecx
call near ptr sub_4d69a0
mov edi, eax
add esp, 4
cmp edi, ebx
je near ptr loc_45b4b3
mov ax, word ptr [edi + 02Ch]
cmp ax, bx
jl near ptr loc_45b4b3
fld dword ptr ds:[unk_858b90]
mov word ptr [esi + 0Ch], ax
fcomp dword ptr [edi + 020h]
fnstsw ax
test ah, 5
jnp short loc_45b3d4
fld dword ptr [edi + 020h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b3d4
fld dword ptr ds:[fZero]
jmp short loc_45b3ef
loc_45b3d4:
fld dword ptr ds:[unk_858b90]
fcomp dword ptr [edi + 020h]
fnstsw ax
test ah, 5
jp short loc_45b3ec
fld dword ptr ds:[unk_858b90]
jmp short loc_45b3ef
loc_45b3ec:
fld dword ptr [edi + 020h]
loc_45b3ef:
fmul dword ptr ds:[unk_859c20]
call near ptr __ftol2
fld dword ptr ds:[unk_858b3c]
mov byte ptr [esi + 0Eh], al
fcomp dword ptr [edi + 024h]
fnstsw ax
test ah, 5
jnp short loc_45b429
fld dword ptr [edi + 024h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b429
fld dword ptr ds:[fZero]
jmp short loc_45b444
loc_45b429:
fld dword ptr ds:[unk_858b3c]
fcomp dword ptr [edi + 024h]
fnstsw ax
test ah, 5
jp short loc_45b441
fld dword ptr ds:[unk_858b3c]
jmp short loc_45b444
loc_45b441:
fld dword ptr [edi + 024h]
loc_45b444:
fmul dword ptr ds:[unk_85989c]
call near ptr __ftol2
fld dword ptr ds:[unk_858ca0]
mov byte ptr [esi + 0Fh], al
fcomp dword ptr [edi + 018h]
fnstsw ax
test ah, 5
jnp short loc_45b47e
fld dword ptr [edi + 018h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b47e
fld dword ptr ds:[fZero]
jmp short loc_45b499
loc_45b47e:
fld dword ptr ds:[unk_858ca0]
fcomp dword ptr [edi + 018h]
fnstsw ax
test ah, 5
jp short loc_45b496
fld dword ptr ds:[unk_858ca0]
jmp short loc_45b499
loc_45b496:
fld dword ptr [edi + 018h]
loc_45b499:
fmul dword ptr ds:[unk_859c1c]
call near ptr __ftol2
mov byte ptr [esi + 010h], al
mov dl, byte ptr [edi + 0Eh]
pop edi
mov byte ptr [esi + 011h], dl
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_45b4b3:
pop edi
mov word ptr [esi + 0Ch], bx
mov byte ptr [esi + 0Eh], bl
mov byte ptr [esi + 0Fh], bl
mov byte ptr [esi + 010h], bl
mov byte ptr [esi + 011h], bl
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
