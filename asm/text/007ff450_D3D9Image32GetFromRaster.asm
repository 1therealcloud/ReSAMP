.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9Image32GetFromD3D9Raster:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __RwD3D9RasterExtOffset:byte
public _D3D9Image32GetFromRaster
public loc_7ff466
public loc_7ff47c
public loc_7ff49a
public loc_7ff4ae
public loc_7ff4cb
public loc_7ff4ec
public loc_7ff4f4
public loc_7ff511
public loc_7ff541
public loc_7ff571
public loc_7ff58e
public loc_7ff5c8
public loc_7ff5d5
public loc_7ff5f2
public loc_7ff61c
public loc_7ff620
public loc_7ff639
public loc_7ff646
public loc_7ff663
public loc_7ff696
public loc_7ff6a0
public loc_7ff6b9
public loc_7ff6d1
public loc_7ff6ee
public loc_7ff729
public loc_7ff748
public loc_7ff765
public loc_7ff796
public loc_7ff7a8
public loc_7ff7c5
public loc_7ff7f8
public loc_7ff80a
public loc_7ff827
public loc_7ff864
public loc_7ff887
public loc_7ff890
public loc_7ff8a0
.text segment byte public use32 'CODE'
_D3D9Image32GetFromRaster:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
mov al, byte ptr [esi + 023h]
and eax, 0Fh
shl eax, 8
jne short loc_7ff47c
loc_7ff466:
mov eax, dword ptr [esp + 01Ch]
push esi
push eax
call near ptr _D3D9Image32GetFromD3D9Raster
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff47c:
mov ecx, dword ptr [esi + 014h]
add ecx, -4
cmp ecx, 01Ch
db 0Fh,087h,0D9h,03h,00h,00h ; ja 0x7ff864
xor edx, edx
db 08Ah,091h ; mov dl, byte ptr [ecx + 0x7ff8a0]
dd offset loc_7ff8a0
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x7ff890]
dd offset loc_7ff890
loc_7ff49a:
mov ebx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test ebx, ebx
je short loc_7ff4ec
test eax, eax
jle near ptr loc_7ff887
loc_7ff4ae:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [esp + 01Ch]
imul eax, ebp
mov ecx, dword ptr [esi + 4]
mov edi, dword ptr [edx + 014h]
add eax, ecx
mov ecx, dword ptr [edx + 010h]
imul ecx, ebp
add ecx, edi
mov edi, dword ptr [esi + 0Ch]
loc_7ff4cb:
xor edx, edx
add ecx, 4
mov dl, byte ptr [eax]
inc eax
dec edi
mov edx, dword ptr [ebx + edx*4]
mov dword ptr [ecx - 4], edx
jne short loc_7ff4cb
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
jl short loc_7ff4ae
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff4ec:
test eax, eax
jle near ptr loc_7ff887
loc_7ff4f4:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 018h]
imul eax, ebp
mov ecx, dword ptr [edx + 010h]
mov ebx, dword ptr [esi + 4]
imul ecx, ebp
mov edi, dword ptr [edx + 014h]
add eax, ebx
add ecx, edi
mov edi, dword ptr [esi + 0Ch]
loc_7ff511:
xor edx, edx
add ecx, 4
mov dl, byte ptr [eax]
mov ebx, edx
or ebx, 0FFFFFF00h
shl ebx, 8
or ebx, edx
shl ebx, 8
or ebx, edx
inc eax
mov dword ptr [ecx - 4], ebx
dec edi
jne short loc_7ff511
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
jl short loc_7ff4f4
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff541:
cmp eax, 0300h
jg near ptr loc_7ff6b9
je near ptr loc_7ff639
cmp eax, 0100h
je short loc_7ff5c8
cmp eax, 0200h
jne near ptr loc_7ff887
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
jle near ptr loc_7ff887
loc_7ff571:
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov eax, dword ptr [ecx + 010h]
mov ebp, dword ptr [esi + 4]
imul eax, edx
mov ebx, dword ptr [ecx + 014h]
add edi, ebp
mov ebp, dword ptr [esi + 0Ch]
add eax, ebx
loc_7ff58e:
mov cx, word ptr [edi]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax + 3], 0FFh
and bl, 0F8h
add edi, 2
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 3
and bl, 0FCh
shl cl, 3
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 2], cl
add eax, 4
dec ebp
jne short loc_7ff58e
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
jl short loc_7ff571
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff5c8:
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
jle near ptr loc_7ff887
loc_7ff5d5:
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov eax, dword ptr [ecx + 010h]
mov ebp, dword ptr [esi + 4]
imul eax, edx
mov ebx, dword ptr [ecx + 014h]
add edi, ebp
mov ebp, dword ptr [esi + 0Ch]
add eax, ebx
loc_7ff5f2:
mov cx, word ptr [edi]
mov ebx, ecx
shr ebx, 7
and bl, 0F8h
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 2
and bl, 0F8h
mov byte ptr [eax + 1], bl
mov bl, cl
shl bl, 3
test ch, ch
mov byte ptr [eax + 2], bl
jns short loc_7ff61c
mov byte ptr [eax + 3], 0FFh
jmp short loc_7ff620
loc_7ff61c:
mov byte ptr [eax + 3], 0
loc_7ff620:
add edi, 2
add eax, 4
dec ebp
jne short loc_7ff5f2
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
jl short loc_7ff5d5
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff639:
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
jle near ptr loc_7ff887
loc_7ff646:
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov eax, dword ptr [ecx + 010h]
mov ebp, dword ptr [esi + 4]
imul eax, edx
mov ebx, dword ptr [ecx + 014h]
add edi, ebp
mov ebp, dword ptr [esi + 0Ch]
add eax, ebx
loc_7ff663:
mov cx, word ptr [edi]
mov ebx, ecx
shr ebx, 4
and bl, 0F0h
mov byte ptr [eax], bl
mov bl, cl
and bl, 0F0h
mov byte ptr [eax + 1], bl
mov bl, cl
shl bl, 4
mov byte ptr [eax + 2], bl
mov ebx, ecx
and ebx, 0F000h
cmp ebx, 0F000h
jne short loc_7ff696
mov byte ptr [eax + 3], 0FFh
jmp short loc_7ff6a0
loc_7ff696:
xor ebx, ebx
mov bl, ch
and bl, 0F0h
mov byte ptr [eax + 3], bl
loc_7ff6a0:
add edi, 2
add eax, 4
dec ebp
jne short loc_7ff663
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
jl short loc_7ff646
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff6b9:
cmp eax, 0A00h
jne near ptr loc_7ff887
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
jle near ptr loc_7ff887
loc_7ff6d1:
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov eax, dword ptr [ecx + 010h]
mov ebp, dword ptr [esi + 4]
imul eax, edx
mov ebx, dword ptr [ecx + 014h]
add edi, ebp
mov ebp, dword ptr [esi + 0Ch]
add eax, ebx
loc_7ff6ee:
mov cx, word ptr [edi]
mov byte ptr [eax + 3], 0FFh
mov ebx, ecx
add edi, 2
shr ebx, 7
and bl, 0F8h
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 2
and bl, 0F8h
shl cl, 3
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 2], cl
add eax, 4
dec ebp
jne short loc_7ff6ee
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
jl short loc_7ff6d1
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff729:
mov eax, dword ptr [esi]
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
add eax, edx
mov eax, dword ptr [eax + 018h]
cmp eax, 016h
jne short loc_7ff796
mov eax, dword ptr [esi + 010h]
xor ebp, ebp
test eax, eax
jle near ptr loc_7ff887
loc_7ff748:
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 018h]
imul ecx, ebp
mov eax, dword ptr [edx + 010h]
mov ebx, dword ptr [esi + 4]
imul eax, ebp
mov edi, dword ptr [edx + 014h]
add ecx, ebx
add eax, edi
mov edi, dword ptr [esi + 0Ch]
loc_7ff765:
mov edx, dword ptr [ecx]
mov byte ptr [eax + 3], 0FFh
mov ebx, edx
mov byte ptr [eax + 2], dl
shr ebx, 010h
mov byte ptr [eax], bl
mov ebx, edx
shr ebx, 8
mov byte ptr [eax + 1], bl
add ecx, 4
add eax, 4
dec edi
jne short loc_7ff765
mov eax, dword ptr [esi + 010h]
inc ebp
cmp ebp, eax
jl short loc_7ff748
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff796:
cmp eax, 015h
jne short loc_7ff7f8
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
jle near ptr loc_7ff887
loc_7ff7a8:
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov eax, dword ptr [ecx + 010h]
mov ebp, dword ptr [esi + 4]
imul eax, edx
mov ebx, dword ptr [ecx + 014h]
add edi, ebp
mov ebp, dword ptr [esi + 0Ch]
add eax, ebx
loc_7ff7c5:
mov ecx, dword ptr [edi]
add edi, 4
mov ebx, ecx
mov byte ptr [eax + 2], cl
shr ebx, 010h
mov byte ptr [eax], bl
mov ebx, ecx
shr ebx, 8
shr ecx, 018h
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 3], cl
add eax, 4
dec ebp
jne short loc_7ff7c5
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
jl short loc_7ff7a8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff7f8:
cmp eax, 023h
db 0Fh,085h,065h,0FCh,0FFh,0FFh ; jne 0x7ff466
mov eax, dword ptr [esi + 010h]
xor edx, edx
test eax, eax
jle short loc_7ff887
loc_7ff80a:
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [esi + 018h]
imul edi, edx
mov ecx, dword ptr [eax + 010h]
mov ebp, dword ptr [esi + 4]
imul ecx, edx
mov ebx, dword ptr [eax + 014h]
add edi, ebp
mov ebp, dword ptr [esi + 0Ch]
add ecx, ebx
loc_7ff827:
mov eax, dword ptr [edi]
add edi, 4
mov ebx, eax
add ecx, 4
shr ebx, 016h
mov byte ptr [ecx - 4], bl
mov ebx, eax
shr ebx, 0Ch
mov byte ptr [ecx - 3], bl
mov ebx, eax
shr ebx, 2
mov byte ptr [ecx - 2], bl
mov bl, 055h
shr eax, 01Eh
imul bl
mov byte ptr [ecx - 1], al
dec ebp
jne short loc_7ff827
mov eax, dword ptr [esi + 010h]
inc edx
cmp edx, eax
jl short loc_7ff80a
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ff864:
push 08000000Ch
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ff887:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
nop
loc_7ff890:
dd offset loc_7ff49a
dd offset loc_7ff541
dd offset loc_7ff729
dd offset loc_7ff864
loc_7ff8a0:
db 00h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h,03h,01h,03h,03h,03h
db 03h,03h,03h,03h,02h,03h,03h,03h,03h,03h,03h,03h,02h,090h,090h,090h
.text ends
end
