.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTextureRasterGenerateMipmaps:near
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern unk_c97c30:byte
public __rwD3D9RasterUnlock
public loc_4ca2aa
public loc_4ca2cc
public loc_4ca323
public loc_4ca342
public loc_4ca370
public loc_4ca3ae
public loc_4ca3b6
public loc_4ca3d2
public loc_4ca3e2
public loc_4ca3f1
public loc_4ca3fc
public loc_4ca448
public loc_4ca45b
public loc_4ca497
public loc_4ca4a3
public loc_4ca4a8
public loc_4ca4b5
public loc_4ca4c0
.text segment byte public use32 'CODE'
__rwD3D9RasterUnlock:
sub esp, 018h
push ebx
push esi
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esi + 4]
xor ebx, ebx
cmp eax, ebx
jne short loc_4ca2aa
pop esi
xor eax, eax
pop ebx
add esp, 018h
ret
loc_4ca2aa:
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
push ebp
push edi
lea edi, [eax + esi*1]
xor eax, eax
mov al, byte ptr [esi + 020h]
and eax, 7
cmp eax, 5
db 0Fh,087h,0F0h,01h,00h,00h ; ja 0x4ca4b5
db 0FFh,024h,085h,0C0h,0A4h,04Ch,00h ; jmp dword ptr [eax*4 + 0x4ca4c0]
loc_4ca2cc:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 038h]
mov eax, dword ptr [edi + 0Ch]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [esi + 02Ch]
mov dword ptr [esi + 0Ch], eax
mov al, byte ptr [esi + 022h]
test al, 4
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 4], ebx
je near ptr loc_4ca4a3
test byte ptr [esi + 023h], 010h
je near ptr loc_4ca4a3
cmp byte ptr [edi + 0Bh], bl
jne near ptr loc_4ca4a3
test byte ptr [edi + 0Ah], 0Fh
jne near ptr loc_4ca4a3
and al, 0F9h
mov byte ptr [esi + 022h], al
mov byte ptr [edi + 0Bh], 0FFh
mov esi, dword ptr [esi]
loc_4ca323:
mov eax, esi
mov esi, dword ptr [eax]
cmp eax, esi
jne short loc_4ca323
push ebx
push eax
call near ptr _RwTextureRasterGenerateMipmaps
add esp, 8
pop edi
pop ebp
pop esi
mov eax, 1
pop ebx
add esp, 018h
ret
loc_4ca342:
mov eax, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
mov dword ptr [esi + 0Ch], edx
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 4], ebx
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 038h]
test byte ptr [esi + 022h], 4
je near ptr loc_4ca497
mov eax, dword ptr [esi]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4ca370:
mov ebp, eax
mov eax, dword ptr [ebp]
cmp ebp, eax
jne short loc_4ca370
mov dl, byte ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
and dl, 7
cmp dl, 5
jne short loc_4ca3e2
mov cl, byte ptr [eax + ebp*1 + 9]
test cl, 0Fh
mov eax, dword ptr [eax + ebp*1]
mov edx, dword ptr [eax]
je short loc_4ca3d2
lea ebx, [esp + 030h]
push ebx
movzx ebx, byte ptr [edi + 0Bh]
movzx ecx, cl
push ebx
shr ecx, 4
push ecx
push eax
call dword ptr [edx + 048h]
xor ebx, ebx
loc_4ca3ae:
cmp eax, ebx
jl near ptr loc_4ca45b
loc_4ca3b6:
cmp ebp, esi
jne short loc_4ca3fc
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [eax]
push ebx
push edx
mov edx, dword ptr [edi + 0Ch]
push ebx
push edx
push eax
call dword ptr [ecx + 078h]
jmp short loc_4ca448
loc_4ca3d2:
lea ecx, [esp + 030h]
push ecx
movzx ecx, byte ptr [edi + 0Bh]
push ecx
push eax
call dword ptr [edx + 048h]
jmp short loc_4ca3ae
loc_4ca3e2:
cmp dword ptr [eax + ebp*1 + 01Ch], ebx
je short loc_4ca3f1
mov edx, dword ptr [eax + ebp*1]
mov dword ptr [esp + 030h], edx
jmp short loc_4ca3b6
loc_4ca3f1:
mov eax, dword ptr ds:[unk_c97c30]
mov dword ptr [esp + 030h], eax
jmp short loc_4ca3b6
loc_4ca3fc:
movsx eax, word ptr [esi + 01Ch]
movsx ecx, word ptr [esi + 01Eh]
mov edx, dword ptr [esi + 0Ch]
add edx, eax
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [esi + 010h]
mov ebx, ecx
add edx, ebx
mov dword ptr [esp + 024h], edx
lea edx, [esp + 010h]
push edx
mov edx, dword ptr [esp + 034h]
push edx
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [edi + 0Ch]
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 078h]
xor ebx, ebx
loc_4ca448:
mov al, byte ptr [esi + 020h]
and al, 7
cmp al, 5
jne short loc_4ca45b
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4ca45b:
mov eax, dword ptr [edi + 0Ch]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
and byte ptr [esi + 022h], 0F9h
mov al, byte ptr [esi + 020h]
and al, 7
cmp al, 5
jne short loc_4ca4a8
test byte ptr [esi + 023h], 010h
je short loc_4ca4a8
cmp byte ptr [edi + 0Bh], bl
jne short loc_4ca4a8
push ebx
push ebp
mov byte ptr [edi + 0Bh], 0FFh
call near ptr _RwTextureRasterGenerateMipmaps
add esp, 8
pop edi
pop ebp
pop esi
mov eax, 1
pop ebx
add esp, 018h
ret
loc_4ca497:
mov edi, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx + 8]
mov al, byte ptr [esi + 022h]
loc_4ca4a3:
and al, 0F9h
mov byte ptr [esi + 022h], al
loc_4ca4a8:
pop edi
pop ebp
pop esi
mov eax, 1
pop ebx
add esp, 018h
ret
loc_4ca4b5:
pop edi
pop ebp
pop esi
xor eax, eax
pop ebx
add esp, 018h
ret
db 090h
loc_4ca4c0:
dd offset loc_4ca2cc
db 0B5h,0A4h,04Ch,00h,042h,0A3h,04Ch,00h,0B5h,0A4h,04Ch,00h,0CCh,0A2h,04Ch,00h
db 042h,0A3h,04Ch,00h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
