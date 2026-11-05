.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PalettizeMipmaps:near
extern _RwEngineInstance:byte
extern _RwImageGammaCorrect:near
extern _TextureImageReadAndSize:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z20RwRasterGetNumLevelsP8RwRaster:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern _textureTKList:byte
extern unk_c97904:byte
extern unk_c97923:byte
extern unk_c97b4c:byte
public _TextureDefaultMipmapRead
public loc_7f4b60
public loc_7f4be3
public loc_7f4c0b
public loc_7f4c27
public loc_7f4c73
public loc_7f4cab
public loc_7f4ccb
public loc_7f4ce7
public loc_7f4d6a
public loc_7f4de5
public loc_7f4e0c
public loc_7f4e80
public loc_7f4ea1
public loc_7f4ea4
public loc_7f4eb4
public loc_7f4eca
public loc_7f4edc
public loc_7f4ef3
public loc_7f4ef9
public loc_7f4f0f
public loc_7f4f13
public loc_7f4f1d
public loc_7f4f48
public loc_7f4f60
public loc_7f4f68
public loc_7f4f7a
public loc_7f4f90
public loc_7f4fa0
public loc_7f4fc0
public loc_7f4fc9
public loc_7f5081
public loc_7f50d3
public loc_7f5126
public loc_7f5132
.text segment byte public use32 'CODE'
_TextureDefaultMipmapRead:
sub esp, 0668h
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 0168h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0678h]
push edi
push 0100h
push esi
push eax
call dword ptr [ecx + 0FCh]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 0100h
jb short loc_7f4b60
movsx eax, byte ptr [esi + 0FFh]
push eax
push 0FFh
push 0100h
push esi
push 08000001Eh
mov dword ptr [esp + 024h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 0277h], 0
loc_7f4b60:
mov ebp, dword ptr [esp + 0680h]
xor esi, esi
cmp ebp, esi
mov byte ptr [esp + 078h], 0
je short loc_7f4be3
cmp byte ptr [ebp], 0
je short loc_7f4be3
mov eax, dword ptr ds:[_RwEngineInstance]
push 0100h
lea edx, [esp + 07Ch]
push ebp
push edx
call dword ptr [eax + 0FCh]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0120h]
add esp, 010h
cmp eax, 0100h
jb short loc_7f4be3
movsx edx, byte ptr [ebp + 0FFh]
push edx
push 0FFh
push 0100h
push ebp
push 08000001Eh
mov dword ptr [esp + 024h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 028h], eax
lea eax, [esp + 024h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 0177h], 0
loc_7f4be3:
mov eax, dword ptr ds:[unk_c97b4c]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov ebx, 4
cmp dword ptr [eax + ecx*1 + 01Ch], esi
je short loc_7f4c0b
mov edx, dword ptr [eax + ecx*1 + 020h]
mov ebx, 08004h
cmp edx, esi
je short loc_7f4c0b
mov ebx, 09004h
loc_7f4c0b:
mov eax, dword ptr [eax + ecx*1 + 030h]
cmp eax, esi
je short loc_7f4c27
push ebx
lea ecx, [esp + 07Ch]
push esi
lea edx, [esp + 0180h]
push ecx
push edx
call eax
add esp, 010h
loc_7f4c27:
lea eax, [esp + 024h]
lea ecx, [esp + 02Ch]
push eax
lea edx, [esp + 024h]
push ecx
lea eax, [esp + 030h]
push edx
push eax
lea ecx, [esp + 088h]
push ebx
lea edx, [esp + 018Ch]
push ecx
push edx
mov dword ptr [esp + 044h], esi
mov dword ptr [esp + 03Ch], esi
call near ptr _TextureImageReadAndSize
mov edi, eax
add esp, 01Ch
cmp edi, esi
mov dword ptr [esp + 038h], edi
jne short loc_7f4c73
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0668h
ret
loc_7f4c73:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 02Ch]
push ecx
push edx
push eax
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
jne short loc_7f4cab
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0668h
ret
loc_7f4cab:
mov eax, dword ptr [esp + 024h]
test ah, ah
jns near ptr loc_7f4f90
test ah, 010h
je short loc_7f4ccb
push edi
push esi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
add esp, 8
jmp near ptr loc_7f4fa0
loc_7f4ccb:
push esi
call near ptr _Z20RwRasterGetNumLevelsP8RwRaster
mov ecx, eax
mov edi, 1
add esp, 4
cmp ecx, edi
mov dword ptr [esp + 010h], ecx
jle near ptr loc_7f4e80
loc_7f4ce7:
mov ecx, dword ptr [esp + 067Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0100h
lea edx, [esp + 017Ch]
push ecx
push edx
call dword ptr [eax + 0FCh]
mov ecx, dword ptr [esp + 0688h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 0100h
jb short loc_7f4d6a
mov eax, dword ptr [esp + 067Ch]
mov dword ptr [esp + 030h], 1
movsx ecx, byte ptr [eax + 0FFh]
push ecx
push 0FFh
push 0100h
push eax
push 08000001Eh
call near ptr _Z8_rwerroriz
lea edx, [esp + 044h]
mov dword ptr [esp + 048h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 0277h], 0
loc_7f4d6a:
test ebp, ebp
mov byte ptr [esp + 078h], 0
je short loc_7f4de5
cmp byte ptr [ebp], 0
je short loc_7f4de5
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0100h
lea eax, [esp + 07Ch]
push ebp
push eax
call dword ptr [ecx + 0FCh]
mov edx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 0100h
jb short loc_7f4de5
movsx eax, byte ptr [ebp + 0FFh]
push eax
push 0FFh
push 0100h
push ebp
push 08000001Eh
mov dword ptr [esp + 02Ch], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 0177h], 0
loc_7f4de5:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr [eax + edx*1 + 030h]
test eax, eax
je short loc_7f4e0c
push ebx
lea ecx, [esp + 07Ch]
push edi
lea edx, [esp + 0180h]
push ecx
push edx
call eax
add esp, 010h
loc_7f4e0c:
push 5
push edi
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
mov eax, dword ptr [esi + 0Ch]
push esi
mov dword ptr [esp + 038h], eax
mov ecx, dword ptr [esi + 010h]
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [esi + 014h]
xor eax, eax
mov dword ptr [esp + 03Ch], edx
mov ah, byte ptr [esi + 023h]
mov al, byte ptr [esi + 020h]
mov dword ptr [esp + 034h], eax
call near ptr _Z14RwRasterUnlockP8RwRaster
lea ecx, [esp + 034h]
lea edx, [esp + 03Ch]
push ecx
lea eax, [esp + 034h]
push edx
lea ecx, [esp + 040h]
push eax
push ecx
lea edx, [esp + 098h]
push ebx
lea eax, [esp + 019Ch]
push edx
push eax
call near ptr _TextureImageReadAndSize
add esp, 02Ch
mov dword ptr [esp + edi*4 + 038h], eax
test eax, eax
je short loc_7f4ea1
mov eax, dword ptr [esp + 010h]
inc edi
cmp edi, eax
jl near ptr loc_7f4ce7
mov ecx, eax
loc_7f4e80:
xor eax, eax
mov al, byte ptr [esi + 023h]
test al, 060h
je short loc_7f4ef3
test al, 040h
je short loc_7f4eca
push 4
lea edx, [esp + 03Ch]
push ecx
push edx
lea eax, [esp + 0284h]
push 0
push eax
jmp short loc_7f4edc
loc_7f4ea1:
dec edi
js short loc_7f4eb4
loc_7f4ea4:
mov ecx, dword ptr [esp + edi*4 + 038h]
push ecx
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
dec edi
jns short loc_7f4ea4
loc_7f4eb4:
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0668h
ret
loc_7f4eca:
push 8
push ecx
lea ecx, [esp + 040h]
lea edx, [esp + 0280h]
push ecx
push 0
push edx
loc_7f4edc:
call near ptr _PalettizeMipmaps
mov eax, dword ptr [esp + 04Ch]
add esp, 014h
push eax
call near ptr _RwImageGammaCorrect
add esp, 4
jmp short loc_7f4f0f
loc_7f4ef3:
xor edi, edi
test ecx, ecx
jle short loc_7f4f13
loc_7f4ef9:
mov ecx, dword ptr [esp + edi*4 + 038h]
push ecx
call near ptr _RwImageGammaCorrect
mov eax, dword ptr [esp + 014h]
add esp, 4
inc edi
cmp edi, eax
jl short loc_7f4ef9
loc_7f4f0f:
mov ecx, dword ptr [esp + 010h]
loc_7f4f13:
xor edi, edi
test ecx, ecx
jle near ptr loc_7f4fc9
loc_7f4f1d:
push 5
push edi
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 0Ch
test eax, eax
je short loc_7f4f48
mov edx, dword ptr [esp + edi*4 + 038h]
push edx
push esi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
add esp, 8
test eax, eax
je short loc_7f4f60
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
loc_7f4f48:
mov eax, dword ptr [esp + edi*4 + 038h]
push eax
call near ptr _Z14RwImageDestroyP7RwImage
mov eax, dword ptr [esp + 014h]
add esp, 4
inc edi
cmp edi, eax
jl short loc_7f4f1d
jmp short loc_7f4fc9
loc_7f4f60:
mov ebx, dword ptr [esp + 010h]
cmp edi, ebx
jge short loc_7f4f7a
loc_7f4f68:
mov ecx, dword ptr [esp + edi*4 + 038h]
push ecx
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
inc edi
cmp edi, ebx
jl short loc_7f4f68
loc_7f4f7a:
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0668h
ret
loc_7f4f90:
push edi
call near ptr _RwImageGammaCorrect
push edi
push esi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
add esp, 0Ch
loc_7f4fa0:
test eax, eax
jne short loc_7f4fc0
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0668h
ret
loc_7f4fc0:
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
loc_7f4fc9:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
push 030006h
mov ecx, dword ptr [edx + eax*1 + 8]
push ecx
call dword ptr [eax + 0144h]
mov edi, eax
add esp, 8
test edi, edi
je short loc_7f4f7a
lea ebx, [edi + 010h]
mov dword ptr [edi + 050h], 0
push edi
mov byte ptr [edi + 051h], 011h
push offset _textureTKList
mov dword ptr [edi + 4], 0
mov byte ptr [ebx], 0
mov byte ptr [edi + 030h], 0
mov dword ptr [edi], esi
mov dword ptr [edi + 054h], 1
mov byte ptr [edi + 050h], 1
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
mov esi, dword ptr [esp + 0684h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 8
push 020h
push esi
push ebx
call dword ptr [edx + 0FCh]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0120h]
add esp, 010h
cmp eax, 020h
mov ebx, 1
jb short loc_7f5081
movsx ecx, byte ptr [esi + 01Fh]
push ecx
push 01Fh
push 020h
push esi
push 08000001Eh
mov dword ptr [esp + 02Ch], ebx
call near ptr _Z8_rwerroriz
lea edx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [edi + 02Fh], 0
loc_7f5081:
test ebp, ebp
lea eax, [edi + 030h]
push 020h
je short loc_7f50d3
push ebp
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0FCh]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0120h]
add esp, 010h
cmp eax, 020h
jb near ptr loc_7f5132
movsx edx, byte ptr [ebp + 01Fh]
push edx
push 01Fh
push 020h
push ebp
push 08000001Eh
mov dword ptr [esp + 02Ch], ebx
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 030h], eax
lea eax, [esp + 02Ch]
push eax
jmp short loc_7f5126
loc_7f50d3:
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset unk_c97904
push eax
call dword ptr [ecx + 0FCh]
mov edx, dword ptr ds:[_RwEngineInstance]
push offset unk_c97904
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 020h
jb short loc_7f5132
movsx eax, byte ptr ds:[unk_c97923]
push eax
push 01Fh
push 020h
push offset unk_c97904
push 08000001Eh
mov dword ptr [esp + 02Ch], ebx
call near ptr _Z8_rwerroriz
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push ecx
loc_7f5126:
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [edi + 04Fh], 0
loc_7f5132:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0668h
ret
db 090h
.text ends
end
