.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern __rwD3D9CheckAutoMipmapGenTextureFormat:near
extern __rwD3D9CheckValidCameraTextureFormat:near
extern __rwD3D9CheckValidTextureFormat:near
extern __rwD3D9CheckValidZBufferTextureFormat:near
extern __rwD3D9PixelFormatInfo:byte
extern _rxD3D9VideoMemoryRasterListAdd:near
extern unk_b4e7e1:byte
extern unk_b4e7e3:byte
public _RwD3D9RasterCreate
public loc_4cd062
public loc_4cd068
public loc_4cd08d
public loc_4cd0c4
public loc_4cd104
public loc_4cd108
public loc_4cd14b
public loc_4cd1a6
public loc_4cd1d1
public loc_4cd1ea
public loc_4cd1fa
public loc_4cd214
public loc_4cd249
.text segment byte public use32 'CODE'
_RwD3D9RasterCreate:
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov eax, edi
and eax, 7
je short loc_4cd062
cmp eax, 1
jne short loc_4cd068
loc_4cd062:
and edi, 0FFFF6FFFh
loc_4cd068:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
mov eax, edi
or eax, 080h
push eax
push 0
push ecx
push edx
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
jne short loc_4cd08d
pop edi
pop esi
ret
loc_4cd08d:
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
mov ecx, edi
push ebx
and ecx, 09000h
cmp ecx, 09000h
push ebp
mov ebp, dword ptr [esp + 01Ch]
lea ebx, [eax + esi*1]
jne short loc_4cd0c4
push ebp
call near ptr __rwD3D9CheckAutoMipmapGenTextureFormat
add esp, 4
test eax, eax
je short loc_4cd0c4
mov dl, byte ptr [ebx + 0Ah]
and dl, 0F1h
or dl, 1
mov byte ptr [ebx + 0Ah], dl
loc_4cd0c4:
mov al, byte ptr [ebx + 0Ah]
and al, 0Fh
neg al
mov ecx, edi
sbb eax, eax
and eax, 0400h
and ecx, 5
cmp cl, 5
mov dword ptr [esp + 020h], eax
jne near ptr loc_4cd1a6
push ebp
mov dword ptr [esp + 020h], 0
call near ptr __rwD3D9CheckValidCameraTextureFormat
add esp, 4
test eax, eax
je near ptr loc_4cd1ea
mov eax, dword ptr [esp + 020h]
or eax, 1
loc_4cd104:
mov dword ptr [esp + 020h], eax
loc_4cd108:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [eax]
push 0
push ebx
push ecx
mov ecx, dword ptr [esp + 02Ch]
push ebp
push ecx
mov ecx, dword ptr [esi + 010h]
shr edi, 0Fh
not edi
and edi, 1
push edi
push ecx
mov ecx, dword ptr [esi + 0Ch]
push ecx
push eax
call dword ptr [edx + 05Ch]
test eax, eax
jl near ptr loc_4cd1ea
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_4cd14b
push esi
call near ptr _rxD3D9VideoMemoryRasterListAdd
add esp, 4
loc_4cd14b:
mov dl, byte ptr [esi + 021h]
mov cl, byte ptr [esi + 023h]
and dl, 07Fh
and cl, 0F0h
cmp ebp, 031545844h
mov byte ptr [esi + 021h], dl
mov byte ptr [esi + 023h], cl
mov dword ptr [ebx + 018h], ebp
jl near ptr loc_4cd214
cmp ebp, 035545844h
jg near ptr loc_4cd214
mov dl, byte ptr [ebx + 0Ah]
and dl, 0Fh
or dl, 010h
cmp ebp, 031545844h
mov byte ptr [ebx + 0Ah], dl
jne short loc_4cd1fa
mov byte ptr [ebx + 8], 0
mov al, byte ptr [esi + 023h]
pop ebp
or al, 2
pop ebx
mov byte ptr [esi + 023h], al
pop edi
mov dword ptr [esi + 014h], 010h
mov eax, esi
pop esi
ret
loc_4cd1a6:
cmp ebp, 046h
jl short loc_4cd1d1
cmp ebp, 050h
jg short loc_4cd1d1
push ebp
mov dword ptr [esp + 020h], 0
call near ptr __rwD3D9CheckValidZBufferTextureFormat
add esp, 4
test eax, eax
je short loc_4cd1ea
mov eax, dword ptr [esp + 020h]
or eax, 2
jmp near ptr loc_4cd104
loc_4cd1d1:
push ebp
mov dword ptr [esp + 020h], 1
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
jne near ptr loc_4cd108
loc_4cd1ea:
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
pop ebp
pop ebx
pop edi
xor eax, eax
pop esi
ret
loc_4cd1fa:
mov byte ptr [ebx + 8], 1
mov al, byte ptr [esi + 023h]
pop ebp
or al, 3
pop ebx
mov byte ptr [esi + 023h], al
pop edi
mov dword ptr [esi + 014h], 010h
mov eax, esi
pop esi
ret
loc_4cd214:
mov cl, byte ptr [ebx + 0Ah]
and cl, 0Fh
cmp ebp, 080h
mov byte ptr [ebx + 0Ah], cl
jge short loc_4cd249
mov al, byte ptr [ebp*4 + __rwD3D9PixelFormatInfo]
mov byte ptr [ebx + 8], al
movzx ecx, byte ptr [ebp*4 + unk_b4e7e1]
mov al, byte ptr [esi + 023h]
mov dword ptr [esi + 014h], ecx
mov dl, byte ptr [ebp*4 + unk_b4e7e3]
or al, dl
mov byte ptr [esi + 023h], al
loc_4cd249:
pop ebp
pop ebx
pop edi
mov eax, esi
pop esi
ret
.text ends
end
