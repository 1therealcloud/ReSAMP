.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9Image32GetFromRaster:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z19RwRasterLockPaletteP8RwRasteri:near
extern _Z21RwRasterUnlockPaletteP8RwRaster:near
extern _Z8_rwerroriz:near
extern __RwD3D9RasterExtOffset:byte
extern aConversionFromC:byte
extern aConversionFromN:byte
extern aConversionFromR:byte
public __rwD3D9ImageGetFromRaster
public loc_7ff2be
public loc_7ff2dd
public loc_7ff2e2
public loc_7ff303
public loc_7ff31e
public loc_7ff366
public loc_7ff36f
public loc_7ff39c
public loc_7ff3a1
public loc_7ff3b9
public loc_7ff3bd
public loc_7ff3e2
public loc_7ff3f9
public loc_7ff40e
public loc_7ff41a
public loc_7ff42c
public loc_7ff43b
.text segment byte public use32 'CODE'
__rwD3D9ImageGetFromRaster:
sub esp, 014h
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
push ebp
mov ebp, dword ptr [esp + 020h]
push esi
xor esi, esi
mov cl, byte ptr [eax + ebp*1 + 0Ah]
mov dword ptr [esp + 0Ch], esi
test cl, 0F0h
mov dword ptr [esp + 8], esi
je short loc_7ff2be
push offset aConversionFromC
push 2
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
pop ebp
add esp, 014h
ret
loc_7ff2be:
mov al, byte ptr [ebp + 022h]
push edi
test al, 2
jne short loc_7ff2dd
push 2
push esi
push ebp
call near ptr _Z12RwRasterLockP8RwRasterhi
mov edi, 1
add esp, 0Ch
mov dword ptr [esp + 010h], edi
jmp short loc_7ff2e2
loc_7ff2dd:
mov edi, 1
loc_7ff2e2:
mov al, byte ptr [ebp + 023h]
push ebx
test al, 060h
mov ebx, 8
je short loc_7ff303
test byte ptr [ebp + 022h], bl
jne short loc_7ff303
push 2
push ebp
call near ptr _Z19RwRasterLockPaletteP8RwRasteri
add esp, 8
mov dword ptr [esp + 010h], edi
loc_7ff303:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [edx + 0Ch]
cmp eax, 020h
jne short loc_7ff31e
push ebp
push edx
call near ptr _D3D9Image32GetFromRaster
add esp, 8
jmp near ptr loc_7ff41a
loc_7ff31e:
cmp eax, ebx
jne near ptr loc_7ff3f9
cmp dword ptr [ebp + 014h], ebx
jne near ptr loc_7ff3e2
test byte ptr [ebp + 023h], 0Fh
je near ptr loc_7ff3e2
mov ecx, dword ptr [ebp + 018h]
mov eax, dword ptr [edx + 010h]
cmp eax, ecx
jne short loc_7ff366
mov eax, dword ptr [ebp + 0Ch]
cmp eax, ecx
jne short loc_7ff366
mov ecx, dword ptr [ebp + 010h]
mov esi, dword ptr [ebp + 4]
imul ecx, eax
mov edi, dword ptr [edx + 014h]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
jmp short loc_7ff39c
loc_7ff366:
mov ecx, dword ptr [ebp + 010h]
xor eax, eax
cmp ecx, esi
jle short loc_7ff3a1
loc_7ff36f:
mov esi, dword ptr [ebp + 018h]
mov edi, dword ptr [ebp + 4]
imul esi, eax
add esi, edi
mov edi, dword ptr [edx + 010h]
imul edi, eax
mov ebx, dword ptr [edx + 014h]
mov ecx, dword ptr [ebp + 0Ch]
add edi, ebx
mov ebx, ecx
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
inc eax
rep movsb
cmp eax, dword ptr [ebp + 010h]
jl short loc_7ff36f
loc_7ff39c:
mov edi, 1
loc_7ff3a1:
mov esi, dword ptr [ebp + 8]
test esi, esi
je short loc_7ff3b9
mov edi, dword ptr [edx + 018h]
mov ecx, 0100h
rep movsd
mov edi, 1
jmp short loc_7ff41a
loc_7ff3b9:
xor eax, eax
mov cl, 0FFh
loc_7ff3bd:
mov esi, dword ptr [edx + 018h]
mov byte ptr [esi + eax*4], al
mov esi, dword ptr [edx + 018h]
mov byte ptr [esi + eax*4 + 1], al
mov esi, dword ptr [edx + 018h]
mov byte ptr [esi + eax*4 + 2], al
mov esi, dword ptr [edx + 018h]
mov byte ptr [esi + eax*4 + 3], cl
inc eax
cmp eax, 0100h
jl short loc_7ff3bd
jmp short loc_7ff41a
loc_7ff3e2:
push offset aConversionFromN
push 2
mov dword ptr [esp + 024h], edi
call near ptr _Z8_rwerroriz
lea ecx, [esp + 024h]
push ecx
jmp short loc_7ff40e
loc_7ff3f9:
push offset aConversionFromR
push 2
mov dword ptr [esp + 024h], edi
call near ptr _Z8_rwerroriz
lea edx, [esp + 024h]
push edx
loc_7ff40e:
mov dword ptr [esp + 02Ch], eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
loc_7ff41a:
mov eax, dword ptr [esp + 010h]
pop ebx
cmp eax, edi
jne short loc_7ff42c
push ebp
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
add esp, 4
loc_7ff42c:
cmp dword ptr [esp + 010h], edi
jne short loc_7ff43b
push ebp
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
loc_7ff43b:
mov eax, edi
pop edi
pop esi
pop ebp
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
