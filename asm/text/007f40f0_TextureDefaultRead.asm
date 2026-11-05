.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PalettizeMipmaps:near
extern _RwEngineInstance:byte
extern _RwImageGammaCorrect:near
extern _RwTextureSetMaskName:near
extern _TextureDefaultMipmapRead:near
extern _TextureImageReadAndSize:near
extern _Z10RwErrorSetP7RwError:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern _textureTKList:byte
extern unk_c97904:byte
extern unk_c97b4c:byte
public _TextureDefaultRead
public loc_7f4132
public loc_7f41a2
public loc_7f4223
public loc_7f424c
public loc_7f4294
public loc_7f42d4
public loc_7f42f5
public loc_7f4307
public loc_7f431d
public loc_7f4359
public loc_7f441c
public loc_7f4485
public loc_7f449b
public loc_7f44a9
.text segment byte public use32 'CODE'
_TextureDefaultRead:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
sub esp, 061Ch
mov edx, dword ptr [ecx + eax*1 + 01Ch]
push ebx
push ebp
push esi
xor esi, esi
cmp edx, esi
push edi
je short loc_7f4132
mov edx, dword ptr [esp + 0634h]
mov eax, dword ptr [esp + 0630h]
push edx
push eax
call near ptr _TextureDefaultMipmapRead
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 061Ch
ret
loc_7f4132:
mov edi, dword ptr [esp + 0630h]
push 0100h
lea ecx, [esp + 0130h]
push edi
push ecx
call dword ptr [eax + 0FCh]
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 0100h
jb short loc_7f41a2
movsx eax, byte ptr [edi + 0FFh]
push eax
push 0FFh
push 0100h
push edi
push 08000001Eh
mov dword ptr [esp + 028h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 028h]
mov dword ptr [esp + 02Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 022Bh], 0
loc_7f41a2:
mov ebp, dword ptr [esp + 0634h]
mov byte ptr [esp + 02Ch], 0
cmp ebp, esi
je short loc_7f4223
cmp byte ptr [ebp], 0
je short loc_7f4223
mov eax, dword ptr ds:[_RwEngineInstance]
push 0100h
lea edx, [esp + 030h]
push ebp
push edx
call dword ptr [eax + 0FCh]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0120h]
add esp, 010h
cmp eax, 0100h
jb short loc_7f4223
movsx edx, byte ptr [ebp + 0FFh]
push edx
push 0FFh
push 0100h
push ebp
push 08000001Eh
mov dword ptr [esp + 028h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 028h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 012Bh], 0
loc_7f4223:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr [edx + ecx*1 + 030h]
cmp eax, esi
je short loc_7f424c
push 4
lea ecx, [esp + 030h]
push esi
lea edx, [esp + 0134h]
push ecx
push edx
call eax
add esp, 010h
loc_7f424c:
lea eax, [esp + 028h]
lea ecx, [esp + 024h]
push eax
lea edx, [esp + 020h]
push ecx
lea eax, [esp + 028h]
push edx
push eax
lea ecx, [esp + 03Ch]
push 4
lea edx, [esp + 0140h]
push ecx
push edx
mov dword ptr [esp + 03Ch], esi
mov dword ptr [esp + 038h], esi
call near ptr _TextureImageReadAndSize
add esp, 01Ch
cmp eax, esi
mov dword ptr [esp + 010h], eax
jne short loc_7f4294
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 061Ch
ret
loc_7f4294:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 024h]
push ecx
push edx
push eax
call near ptr _Z14RwRasterCreateiiii
mov ebx, eax
add esp, 010h
cmp ebx, esi
mov dword ptr [esp + 014h], ebx
jne short loc_7f42d4
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 061Ch
ret
loc_7f42d4:
xor eax, eax
mov al, byte ptr [ebx + 023h]
test al, 060h
je short loc_7f431d
test al, 040h
je short loc_7f42f5
push 4
lea edx, [esp + 014h]
push 1
push edx
lea eax, [esp + 0238h]
push esi
push eax
jmp short loc_7f4307
loc_7f42f5:
push 8
lea ecx, [esp + 014h]
push 1
push ecx
lea edx, [esp + 0238h]
push esi
push edx
loc_7f4307:
call near ptr _PalettizeMipmaps
mov ecx, dword ptr [esp + 024h]
lea eax, [esp + 0240h]
add esp, 014h
mov dword ptr [ecx + 018h], eax
loc_7f431d:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _RwImageGammaCorrect
mov eax, dword ptr [esp + 014h]
push eax
push ebx
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
add esp, 0Ch
test eax, eax
jne short loc_7f4359
push ebx
call near ptr _Z15RwRasterDestroyP8RwRaster
mov ecx, dword ptr [esp + 014h]
push ecx
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 061Ch
ret
loc_7f4359:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _Z14RwImageDestroyP7RwImage
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
push 030006h
mov edx, dword ptr [ecx + eax*1 + 8]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
add esp, 0Ch
test esi, esi
je near ptr loc_7f4485
mov eax, dword ptr [esp + 014h]
lea ebx, [esi + 010h]
mov dword ptr [esi + 050h], 0
push esi
mov byte ptr [esi + 051h], 011h
push offset _textureTKList
mov dword ptr [esi + 4], 0
mov byte ptr [ebx], 0
mov byte ptr [esi + 030h], 0
mov dword ptr [esi], eax
mov dword ptr [esi + 054h], 1
mov byte ptr [esi + 050h], 1
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 8
push 020h
push edi
push ebx
call dword ptr [ecx + 0FCh]
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 020h
jb short loc_7f441c
movsx eax, byte ptr [edi + 01Fh]
push eax
push 01Fh
push 020h
push edi
push 08000001Eh
mov dword ptr [esp + 028h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 028h]
mov dword ptr [esp + 02Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esi + 02Fh], 0
loc_7f441c:
test ebp, ebp
je short loc_7f449b
mov edx, dword ptr ds:[_RwEngineInstance]
push 020h
lea eax, [esi + 030h]
push ebp
push eax
call dword ptr [edx + 0FCh]
mov eax, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [eax + 0120h]
add esp, 010h
cmp eax, 020h
jb short loc_7f44a9
movsx ecx, byte ptr [ebp + 01Fh]
push ecx
push 01Fh
push 020h
push ebp
push 08000001Eh
mov dword ptr [esp + 028h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 028h]
mov dword ptr [esp + 02Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esi + 04Fh], 0
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 061Ch
ret
loc_7f4485:
push ebx
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 061Ch
ret
loc_7f449b:
push offset unk_c97904
push esi
call near ptr _RwTextureSetMaskName
add esp, 8
loc_7f44a9:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 061Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
