.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PalettizeMipmaps:near
extern _RwImageCreateResample:near
extern _RwImageGammaCorrect:near
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z20RwImageSetFromRasterP7RwImageP8RwRaster:near
extern _Z20RwRasterGetNumLevelsP8RwRaster:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern rwImageCopy?3:near
public _TextureRasterDefaultBuildMipmaps
public loc_7f5190
public loc_7f519c
public loc_7f51d0
public loc_7f51dc
public loc_7f51e2
public loc_7f51e6
public loc_7f51f3
public loc_7f5218
public loc_7f524f
public loc_7f525c
public loc_7f52c8
public loc_7f52cb
public loc_7f52e3
public loc_7f52e6
public loc_7f52fb
public loc_7f5334
public loc_7f5349
public loc_7f5358
public loc_7f535e
public loc_7f5370
public loc_7f5376
public loc_7f539a
public loc_7f53b2
public loc_7f53b7
.text segment byte public use32 'CODE'
_TextureRasterDefaultBuildMipmaps:
sub esp, 0440h
push ebx
mov ebx, dword ptr [esp + 044Ch]
push ebp
push esi
mov esi, dword ptr [esp + 0450h]
push edi
test ebx, ebx
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 010h]
jne short loc_7f519c
push 020h
push ecx
push eax
call near ptr _Z13RwImageCreateiii
mov edi, eax
add esp, 0Ch
test edi, edi
mov dword ptr [esp + 010h], edi
je short loc_7f51e6
push edi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_7f5190
pop edi
pop esi
pop ebp
pop ebx
add esp, 0440h
ret
loc_7f5190:
push esi
push edi
call near ptr _Z20RwImageSetFromRasterP7RwImageP8RwRaster
add esp, 8
jmp short loc_7f51e2
loc_7f519c:
cmp dword ptr [ebx + 0Ch], 020h
je short loc_7f51dc
push 020h
push ecx
push eax
call near ptr _Z13RwImageCreateiii
mov edi, eax
add esp, 0Ch
test edi, edi
mov dword ptr [esp + 010h], edi
je short loc_7f51e6
push edi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_7f51d0
pop edi
pop esi
pop ebp
pop ebx
add esp, 0440h
ret
loc_7f51d0:
push ebx
push edi
call near ptr rwImageCopy?3
add esp, 8
jmp short loc_7f51e2
loc_7f51dc:
mov edi, ebx
mov dword ptr [esp + 010h], edi
loc_7f51e2:
test edi, edi
jne short loc_7f51f3
loc_7f51e6:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0440h
ret
loc_7f51f3:
mov al, byte ptr [esi + 023h]
push esi
mov bl, al
and ebx, 010h
mov cl, bl
not cl
and cl, al
mov byte ptr [esi + 023h], cl
call near ptr _Z20RwRasterGetNumLevelsP8RwRaster
mov ebp, eax
mov edi, 1
add esp, 4
cmp ebp, edi
jle short loc_7f525c
loc_7f5218:
push 2
push edi
push esi
mov dword ptr [esp + edi*4 + 01Ch], 0
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 0Ch
test eax, eax
je short loc_7f524f
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esp + edi*4 + 0Ch]
push edx
push eax
push ecx
call near ptr _RwImageCreateResample
push esi
mov dword ptr [esp + edi*4 + 020h], eax
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 010h
loc_7f524f:
mov eax, dword ptr [esp + edi*4 + 010h]
test eax, eax
je short loc_7f52c8
inc edi
cmp edi, ebp
jl short loc_7f5218
loc_7f525c:
xor eax, eax
mov al, byte ptr [esi + 023h]
test al, 060h
je near ptr loc_7f5358
test al, 040h
lea eax, [esp + 050h]
je near ptr loc_7f52fb
mov edi, dword ptr [esp + 0458h]
push 4
lea edx, [esp + 014h]
push ebp
push edx
push edi
push eax
call near ptr _PalettizeMipmaps
add esp, 014h
test eax, eax
jne near ptr loc_7f5349
test ebp, ebp
jle near ptr loc_7f5349
mov eax, dword ptr [esp + 010h]
cmp eax, edi
je near ptr loc_7f5334
push eax
call near ptr _Z14RwImageDestroyP7RwImage
mov al, byte ptr [esi + 023h]
add esp, 4
or al, bl
mov byte ptr [esi + 023h], al
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0440h
ret
loc_7f52c8:
dec edi
js short loc_7f52e6
loc_7f52cb:
mov eax, dword ptr [esp + edi*4 + 010h]
mov ecx, dword ptr [esp + 0458h]
cmp eax, ecx
je short loc_7f52e3
push eax
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
loc_7f52e3:
dec edi
jns short loc_7f52cb
loc_7f52e6:
mov al, byte ptr [esi + 023h]
pop edi
or al, bl
mov byte ptr [esi + 023h], al
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0440h
ret
loc_7f52fb:
mov edx, dword ptr [esp + 0458h]
push 8
lea ecx, [esp + 014h]
push ebp
push ecx
push edx
push eax
call near ptr _PalettizeMipmaps
add esp, 014h
test eax, eax
jne short loc_7f5349
test ebp, ebp
jle short loc_7f5349
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0458h]
cmp eax, ecx
je short loc_7f5334
push eax
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
loc_7f5334:
mov al, byte ptr [esi + 023h]
pop edi
or al, bl
mov byte ptr [esi + 023h], al
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0440h
ret
loc_7f5349:
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _RwImageGammaCorrect
add esp, 4
jmp short loc_7f5370
loc_7f5358:
xor edi, edi
test ebp, ebp
jle short loc_7f5370
loc_7f535e:
mov edx, dword ptr [esp + edi*4 + 010h]
push edx
call near ptr _RwImageGammaCorrect
add esp, 4
inc edi
cmp edi, ebp
jl short loc_7f535e
loc_7f5370:
xor edi, edi
test ebp, ebp
jle short loc_7f53b7
loc_7f5376:
push 5
push edi
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 0Ch
test eax, eax
je short loc_7f539a
mov eax, dword ptr [esp + edi*4 + 010h]
push eax
push esi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 0Ch
loc_7f539a:
mov eax, dword ptr [esp + edi*4 + 010h]
mov ecx, dword ptr [esp + 0458h]
cmp eax, ecx
je short loc_7f53b2
push eax
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
loc_7f53b2:
inc edi
cmp edi, ebp
jl short loc_7f5376
loc_7f53b7:
mov al, byte ptr [esi + 023h]
pop edi
or al, bl
mov byte ptr [esi + 023h], al
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 0440h
ret
db 090h,090h,090h,090h
.text ends
end
