.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwPalQuantAddImage:near
extern _RwPalQuantInit:near
extern _RwPalQuantMatchImage:near
extern _RwPalQuantResolvePalette:near
extern _RwPalQuantTerm:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern __RwD3D9RasterExtOffset:byte
extern __chkstk:near
extern __rwD3D9ImageFindFormat:near
public _D3D9RasterPalletizedSetFromImage
public loc_800d8f
public loc_800daa
public loc_800dd7
public loc_800de0
public loc_800e0d
public loc_800e54
public loc_800e84
public loc_800ea0
public loc_800ecd
public loc_800ee0
public loc_800ef0
public loc_800f14
public loc_800f24
public loc_800f40
public loc_800f55
public loc_800f68
public loc_800fa3
public loc_800fae
public loc_800fca
public loc_80101f
public loc_80103e
public loc_801055
public loc_8010a8
public loc_8010bf
public loc_8010db
public loc_8010f0
public loc_801103
public loc_801130
public loc_80114f
public loc_801166
public loc_801179
public loc_80118c
public loc_80119b
public loc_8011ad
public loc_8011b4
public loc_8011d0
public loc_8011e5
public loc_8011f8
public loc_80122a
public loc_801235
public loc_801251
public loc_8012ad
public loc_8012cc
public loc_8012dc
public loc_801336
public loc_801349
public loc_801365
public loc_80137a
public loc_801382
.text segment byte public use32 'CODE'
_D3D9RasterPalletizedSetFromImage:
mov eax, 0410Ch
call near ptr __chkstk
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
push ebx
mov ebx, dword ptr [esp + 04114h]
push ebp
add eax, ebx
push esi
mov cl, byte ptr [ebx + 023h]
push edi
and cl, 0Fh
mov dword ptr [esp + 010h], eax
cmp cl, 4
je near ptr loc_800e54
mov ebp, dword ptr [esp + 04124h]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, 4
je near ptr loc_800daa
cmp eax, 8
je near ptr loc_800daa
mov edi, dword ptr [ebx + 014h]
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 4]
push edi
push edx
push eax
call near ptr _Z13RwImageCreateiii
mov esi, eax
add esp, 0Ch
test esi, esi
je near ptr loc_801382
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
lea ecx, [esp + 0118h]
push ecx
call near ptr _RwPalQuantInit
add esp, 8
test eax, eax
je near ptr loc_801382
push 03F800000h
lea edx, [esp + 0118h]
push ebp
push edx
call near ptr _RwPalQuantAddImage
mov edx, 1
mov ecx, edi
shl edx, cl
lea eax, [esp + 0120h]
push eax
mov eax, dword ptr [esi + 018h]
push edx
push eax
call near ptr _RwPalQuantResolvePalette
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 010h]
lea ecx, [esp + 012Ch]
push ebp
push ecx
mov ecx, dword ptr [esi + 014h]
push 0
push edx
push eax
push ecx
call near ptr _RwPalQuantMatchImage
lea edx, [esp + 0144h]
push edx
call near ptr _RwPalQuantTerm
mov edi, dword ptr [esp + 044h]
add esp, 034h
mov al, byte ptr [edi + 8]
test al, al
je short loc_800d8f
push esi
call near ptr __rwD3D9ImageFindFormat
and eax, 0F00h
add esp, 4
cmp eax, 0600h
jne short loc_800d8f
mov al, byte ptr [ebx + 023h]
and al, 0FEh
or al, 6
mov byte ptr [ebx + 023h], al
mov byte ptr [edi + 8], 0
loc_800d8f:
push esi
push ebx
call near ptr _D3D9RasterPalletizedSetFromImage
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_800daa:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 010h]
cmp ecx, eax
jne short loc_800dd7
mov edx, dword ptr [ebx + 0Ch]
cmp edx, eax
jne short loc_800dd7
mov ecx, dword ptr [ebx + 010h]
mov esi, dword ptr [ebp + 014h]
imul ecx, edx
mov edi, dword ptr [ebx + 4]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
jmp short loc_800e0d
loc_800dd7:
mov ecx, dword ptr [ebx + 010h]
xor eax, eax
test ecx, ecx
jle short loc_800e0d
loc_800de0:
mov esi, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
imul esi, eax
add esi, edi
mov edi, dword ptr [ebx + 018h]
imul edi, eax
mov edx, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx + 0Ch]
add edi, edx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
inc eax
rep movsb
cmp eax, dword ptr [ebx + 010h]
jl short loc_800de0
loc_800e0d:
mov eax, dword ptr [esp + 010h]
mov cl, byte ptr [eax + 0Bh]
test cl, cl
jne near ptr loc_801382
mov ebx, dword ptr [ebx + 8]
test ebx, ebx
je near ptr loc_801382
mov ecx, dword ptr [ebp + 0Ch]
mov edx, 1
shl edx, cl
mov esi, dword ptr [ebp + 018h]
mov edi, ebx
shl edx, 2
mov ecx, edx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_800e54:
mov eax, dword ptr [eax + 018h]
cmp eax, 01Bh
jne near ptr loc_800f68
mov edx, dword ptr [esp + 04124h]
mov ecx, dword ptr [edx + 0Ch]
cmp ecx, 4
je short loc_800ee0
cmp ecx, 8
je short loc_800ee0
mov eax, dword ptr [ebx + 010h]
xor ecx, ecx
test eax, eax
jle near ptr loc_801382
mov eax, dword ptr [ebx + 0Ch]
loc_800e84:
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [edx + 014h]
imul esi, ecx
add esi, edi
mov edi, dword ptr [ebx + 018h]
imul edi, ecx
mov ebp, dword ptr [ebx + 4]
add edi, ebp
xor ebp, ebp
test eax, eax
jle short loc_800ecd
loc_800ea0:
mov dl, byte ptr [esi + 1]
mov al, byte ptr [esi + 2]
and dl, 0E7h
add esi, 4
shr al, 3
or dl, al
mov al, byte ptr [esi - 4]
shr dl, 3
and al, 0E0h
or dl, al
mov byte ptr [edi], dl
mov eax, dword ptr [ebx + 0Ch]
inc edi
inc ebp
cmp ebp, eax
jl short loc_800ea0
mov edx, dword ptr [esp + 04124h]
loc_800ecd:
mov esi, dword ptr [ebx + 010h]
inc ecx
cmp ecx, esi
jl short loc_800e84
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_800ee0:
mov ebp, 1
xor edi, edi
shl ebp, cl
test ebp, ebp
jle short loc_800f14
mov esi, dword ptr [edx + 018h]
loc_800ef0:
mov cl, byte ptr [esi + 1]
mov al, byte ptr [esi + 2]
and cl, 0E7h
add esi, 4
shr al, 3
or cl, al
mov al, byte ptr [esi - 4]
shr cl, 3
and al, 0E0h
or cl, al
mov byte ptr [esp + edi*1 + 014h], cl
inc edi
cmp edi, ebp
jl short loc_800ef0
loc_800f14:
mov eax, dword ptr [ebx + 010h]
xor ebp, ebp
test eax, eax
jle near ptr loc_801382
mov ecx, dword ptr [ebx + 0Ch]
loc_800f24:
mov eax, dword ptr [edx + 010h]
mov esi, dword ptr [edx + 014h]
imul eax, ebp
add eax, esi
mov esi, dword ptr [ebx + 018h]
imul esi, ebp
mov edi, dword ptr [ebx + 4]
add esi, edi
xor edi, edi
test ecx, ecx
jle short loc_800f55
loc_800f40:
xor ecx, ecx
mov cl, byte ptr [eax]
inc eax
inc esi
inc edi
mov cl, byte ptr [esp + ecx*1 + 014h]
mov byte ptr [esi - 1], cl
mov ecx, dword ptr [ebx + 0Ch]
cmp edi, ecx
jl short loc_800f40
loc_800f55:
mov eax, dword ptr [ebx + 010h]
inc ebp
cmp ebp, eax
jl short loc_800f24
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_800f68:
cmp eax, 034h
jne near ptr loc_801103
mov edx, dword ptr [esp + 04124h]
mov ecx, dword ptr [edx + 0Ch]
cmp ecx, 4
je near ptr loc_80103e
cmp ecx, 8
je near ptr loc_80103e
mov eax, dword ptr [ebx + 010h]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 010h], ecx
jle near ptr loc_801382
mov eax, dword ptr [ebx + 0Ch]
jmp short loc_800fae
loc_800fa3:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 04124h]
loc_800fae:
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [edx + 014h]
imul esi, ecx
add esi, edi
mov edi, dword ptr [ebx + 018h]
imul edi, ecx
mov edx, dword ptr [ebx + 4]
xor ebp, ebp
add edi, edx
test eax, eax
jle short loc_80101f
loc_800fca:
xor eax, eax
mov al, byte ptr [esi + 1]
add esi, 4
lea edx, [eax*8]
sub edx, eax
lea ecx, [eax + edx*4]
lea ecx, [eax + ecx*2]
xor eax, eax
mov al, byte ptr [esi - 2]
lea edx, [eax + eax*4]
lea eax, [eax + edx*2]
xor edx, edx
mov dl, byte ptr [esi - 4]
add ecx, eax
imul edx, edx, 01Eh
add ecx, edx
mov eax, 051EB851Fh
imul ecx
mov cl, byte ptr [esi - 1]
sar edx, 5
mov eax, edx
and cl, 0F0h
shr eax, 01Fh
add edx, eax
sar edx, 4
or dl, cl
mov byte ptr [edi], dl
mov eax, dword ptr [ebx + 0Ch]
inc edi
inc ebp
cmp ebp, eax
jl short loc_800fca
loc_80101f:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ebx + 010h]
inc ecx
cmp ecx, edx
mov dword ptr [esp + 010h], ecx
jl near ptr loc_800fa3
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_80103e:
mov ebp, 1
xor edi, edi
shl ebp, cl
test ebp, ebp
jle short loc_8010a8
mov edx, dword ptr [esp + 04124h]
mov esi, dword ptr [edx + 018h]
loc_801055:
xor eax, eax
mov al, byte ptr [esi + 1]
add esi, 4
lea ecx, [eax*8]
sub ecx, eax
lea edx, [eax + ecx*4]
lea ecx, [eax + edx*2]
xor eax, eax
mov al, byte ptr [esi - 2]
lea edx, [eax + eax*4]
lea eax, [eax + edx*2]
xor edx, edx
mov dl, byte ptr [esi - 4]
add ecx, eax
imul edx, edx, 01Eh
add ecx, edx
mov eax, 051EB851Fh
imul ecx
mov cl, byte ptr [esi - 1]
sar edx, 5
mov eax, edx
and cl, 0F0h
shr eax, 01Fh
add edx, eax
sar edx, 4
or dl, cl
mov byte ptr [esp + edi*1 + 014h], dl
inc edi
cmp edi, ebp
jl short loc_801055
loc_8010a8:
mov eax, dword ptr [ebx + 010h]
xor ebp, ebp
test eax, eax
jle near ptr loc_801382
mov ecx, dword ptr [ebx + 0Ch]
mov edx, dword ptr [esp + 04124h]
loc_8010bf:
mov eax, dword ptr [edx + 010h]
mov esi, dword ptr [edx + 014h]
imul eax, ebp
add eax, esi
mov esi, dword ptr [ebx + 018h]
imul esi, ebp
mov edi, dword ptr [ebx + 4]
add esi, edi
xor edi, edi
test ecx, ecx
jle short loc_8010f0
loc_8010db:
xor ecx, ecx
mov cl, byte ptr [eax]
inc eax
inc esi
inc edi
mov cl, byte ptr [esp + ecx*1 + 014h]
mov byte ptr [esi - 1], cl
mov ecx, dword ptr [ebx + 0Ch]
cmp edi, ecx
jl short loc_8010db
loc_8010f0:
mov eax, dword ptr [ebx + 010h]
inc ebp
cmp ebp, eax
jl short loc_8010bf
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_801103:
cmp eax, 01Ch
jne near ptr loc_8011f8
mov edi, dword ptr [esp + 04124h]
mov ecx, dword ptr [edi + 0Ch]
cmp ecx, 4
je short loc_801179
cmp ecx, 8
je short loc_801179
mov eax, dword ptr [ebx + 010h]
xor ebp, ebp
test eax, eax
jle near ptr loc_801382
mov edx, dword ptr [ebx + 0Ch]
loc_801130:
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [edi + 014h]
imul ecx, ebp
add ecx, eax
mov eax, dword ptr [ebx + 018h]
imul eax, ebp
mov esi, dword ptr [ebx + 4]
add eax, esi
xor esi, esi
test edx, edx
jle short loc_801166
lea edi, [ecx + 3]
loc_80114f:
mov dl, byte ptr [edi]
add edi, 4
mov byte ptr [eax], dl
mov edx, dword ptr [ebx + 0Ch]
inc eax
inc esi
cmp esi, edx
jl short loc_80114f
mov edi, dword ptr [esp + 04124h]
loc_801166:
mov eax, dword ptr [ebx + 010h]
inc ebp
cmp ebp, eax
jl short loc_801130
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_801179:
mov esi, 1
xor eax, eax
shl esi, cl
test esi, esi
jle short loc_80119b
mov ebp, dword ptr [edi + 018h]
add ebp, 3
loc_80118c:
mov cl, byte ptr [ebp]
add ebp, 4
mov byte ptr [esp + eax*1 + 014h], cl
inc eax
cmp eax, esi
jl short loc_80118c
loc_80119b:
mov eax, dword ptr [ebx + 010h]
xor ebp, ebp
test eax, eax
jle near ptr loc_801382
mov ecx, dword ptr [ebx + 0Ch]
jmp short loc_8011b4
loc_8011ad:
mov edi, dword ptr [esp + 04124h]
loc_8011b4:
mov esi, dword ptr [ebx + 018h]
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [edi + 014h]
imul esi, ebp
imul eax, ebp
mov edi, dword ptr [ebx + 4]
add eax, edx
add esi, edi
xor edi, edi
test ecx, ecx
jle short loc_8011e5
loc_8011d0:
xor edx, edx
mov dl, byte ptr [eax]
inc eax
inc esi
inc edi
mov cl, byte ptr [esp + edx*1 + 014h]
mov byte ptr [esi - 1], cl
mov ecx, dword ptr [ebx + 0Ch]
cmp edi, ecx
jl short loc_8011d0
loc_8011e5:
mov eax, dword ptr [ebx + 010h]
inc ebp
cmp ebp, eax
jl short loc_8011ad
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_8011f8:
mov esi, dword ptr [esp + 04124h]
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, 4
je near ptr loc_8012cc
cmp ecx, 8
je near ptr loc_8012cc
mov eax, dword ptr [ebx + 010h]
xor edx, edx
test eax, eax
mov dword ptr [esp + 010h], edx
jle near ptr loc_801382
mov eax, dword ptr [ebx + 0Ch]
jmp short loc_801235
loc_80122a:
mov esi, dword ptr [esp + 04124h]
mov edx, dword ptr [esp + 010h]
loc_801235:
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [esi + 014h]
imul ecx, edx
add ecx, edi
mov edi, dword ptr [ebx + 018h]
imul edi, edx
mov esi, dword ptr [ebx + 4]
xor ebp, ebp
add edi, esi
test eax, eax
jle short loc_8012ad
loc_801251:
xor eax, eax
mov al, byte ptr [ecx + 1]
add ecx, 4
lea edx, [eax*8]
sub edx, eax
lea edx, [eax + edx*4]
lea esi, [eax + edx*2]
xor eax, eax
mov al, byte ptr [ecx - 2]
lea edx, [eax + eax*4]
lea eax, [eax + edx*2]
xor edx, edx
mov dl, byte ptr [ecx - 4]
add esi, eax
imul edx, edx, 01Eh
add esi, edx
mov eax, 051EB851Fh
imul esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
xor eax, eax
mov al, byte ptr [ecx - 1]
imul edx, eax
mov eax, 080808081h
mul edx
shr edx, 7
mov byte ptr [edi], dl
mov eax, dword ptr [ebx + 0Ch]
inc edi
inc ebp
cmp ebp, eax
jl short loc_801251
loc_8012ad:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ebx + 010h]
inc ecx
cmp ecx, edx
mov dword ptr [esp + 010h], ecx
jl near ptr loc_80122a
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
loc_8012cc:
mov ebp, 1
xor edi, edi
shl ebp, cl
test ebp, ebp
jle short loc_801336
mov ecx, dword ptr [esi + 018h]
loc_8012dc:
xor eax, eax
mov al, byte ptr [ecx + 1]
add ecx, 4
lea edx, [eax*8]
sub edx, eax
lea edx, [eax + edx*4]
lea esi, [eax + edx*2]
xor eax, eax
mov al, byte ptr [ecx - 2]
lea edx, [eax + eax*4]
lea eax, [eax + edx*2]
xor edx, edx
mov dl, byte ptr [ecx - 4]
add esi, eax
imul edx, edx, 01Eh
add esi, edx
mov eax, 051EB851Fh
imul esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
xor eax, eax
mov al, byte ptr [ecx - 1]
imul edx, eax
mov eax, 080808081h
mul edx
shr edx, 7
mov byte ptr [esp + edi*1 + 014h], dl
inc edi
cmp edi, ebp
jl short loc_8012dc
loc_801336:
mov eax, dword ptr [ebx + 010h]
xor ebp, ebp
test eax, eax
jle short loc_801382
mov ecx, dword ptr [ebx + 0Ch]
mov edx, dword ptr [esp + 04124h]
loc_801349:
mov eax, dword ptr [edx + 010h]
mov esi, dword ptr [edx + 014h]
imul eax, ebp
add eax, esi
mov esi, dword ptr [ebx + 018h]
imul esi, ebp
mov edi, dword ptr [ebx + 4]
add esi, edi
xor edi, edi
test ecx, ecx
jle short loc_80137a
loc_801365:
xor ecx, ecx
mov cl, byte ptr [eax]
inc eax
inc esi
inc edi
mov cl, byte ptr [esp + ecx*1 + 014h]
mov byte ptr [esi - 1], cl
mov ecx, dword ptr [ebx + 0Ch]
cmp edi, ecx
jl short loc_801365
loc_80137a:
mov eax, dword ptr [ebx + 010h]
inc ebp
cmp ebp, eax
jl short loc_801349
loc_801382:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0410Ch
ret
db 090h,090h,090h
.text ends
end
