.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwImageReadMaskedImage:near
extern _RwImageResample:near
extern _RwPalQuantAddImage:near
extern _RwPalQuantInit:near
extern _RwPalQuantMatchImage:near
extern _RwPalQuantResolvePalette:near
extern _RwPalQuantTerm:near
extern _Z10RwErrorSetP7RwError:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_:near
extern _Z8_rwerroriz:near
extern __chkstk:near
extern rwImageCopy?3:near
extern sub_803310:near
public _TextureImageReadAndSize
public loc_7f4715
public loc_7f4739
public loc_7f47bd
public loc_7f47df
public loc_7f4805
public loc_7f481e
public loc_7f4877
public loc_7f488e
public loc_7f48c3
public loc_7f48ec
public loc_7f4903
public loc_7f4930
public loc_7f4959
public loc_7f4a17
public loc_7f4abd
public loc_7f4ac7
.text segment byte public use32 'CODE'
_TextureImageReadAndSize:
mov eax, 04610h
call near ptr __chkstk
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 04620h]
push edi
push 0100h
lea eax, [esp + 011Ch]
push esi
push eax
call dword ptr [ecx + 0FCh]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 0100h
mov ebx, 1
jb short loc_7f4715
movsx eax, byte ptr [esi + 0FFh]
push eax
push 0FFh
push 0100h
push esi
push 08000001Eh
mov dword ptr [esp + 024h], ebx
call near ptr _Z8_rwerroriz
lea ecx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 0217h], 0
loc_7f4715:
push esi
call near ptr sub_803310
add esp, 4
test eax, eax
je short loc_7f4739
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 011Ch]
push edx
call dword ptr [eax + 0100h]
add esp, 8
loc_7f4739:
mov esi, dword ptr [esp + 04628h]
mov byte ptr [esp + 018h], 0
test esi, esi
je near ptr loc_7f47df
cmp byte ptr [esi], 0
je near ptr loc_7f47df
mov edx, dword ptr ds:[_RwEngineInstance]
push 0100h
lea ecx, [esp + 01Ch]
push esi
push ecx
call dword ptr [edx + 0FCh]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0120h]
add esp, 010h
cmp eax, 0100h
jb short loc_7f47bd
movsx ecx, byte ptr [esi + 0FFh]
push ecx
push 0FFh
push 0100h
push esi
push 08000001Eh
mov dword ptr [esp + 024h], ebx
call near ptr _Z8_rwerroriz
lea edx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [esp + 0117h], 0
loc_7f47bd:
push esi
call near ptr sub_803310
add esp, 4
test eax, eax
je short loc_7f47df
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
lea eax, [esp + 01Ch]
push eax
call dword ptr [ecx + 0100h]
add esp, 8
loc_7f47df:
lea edx, [esp + 018h]
lea eax, [esp + 0118h]
push edx
push eax
call near ptr _RwImageReadMaskedImage
mov esi, eax
add esp, 8
test esi, esi
jne short loc_7f4805
pop edi
pop esi
pop ebp
pop ebx
add esp, 04610h
ret
loc_7f4805:
mov ebp, dword ptr [esp + 04630h]
mov edi, dword ptr [esp + 04634h]
cmp dword ptr [ebp], 0
je short loc_7f481e
cmp dword ptr [edi], 0
jne short loc_7f4877
loc_7f481e:
mov ecx, dword ptr [esp + 0463Ch]
mov edx, dword ptr [esp + 04638h]
mov eax, dword ptr [esp + 0462Ch]
push ecx
push edx
push edi
push ebp
push eax
push esi
call near ptr _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_
add esp, 018h
test eax, eax
jne short loc_7f4877
push esi
call near ptr _Z14RwImageDestroyP7RwImage
push 080000009h
mov dword ptr [esp + 018h], ebx
call near ptr _Z8_rwerroriz
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04610h
ret
loc_7f4877:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [ebp]
cmp eax, ecx
jne short loc_7f488e
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [edi]
cmp edx, ecx
je near ptr loc_7f4ac7
loc_7f488e:
mov ebx, dword ptr [esi + 0Ch]
cmp ebx, 020h
je short loc_7f4903
mov ecx, dword ptr [esi + 8]
push 020h
push ecx
push eax
mov edi, esi
call near ptr _Z13RwImageCreateiii
mov esi, eax
add esp, 0Ch
test esi, esi
jne short loc_7f48c3
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04610h
ret
loc_7f48c3:
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_7f48ec
push esi
call near ptr _Z14RwImageDestroyP7RwImage
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04610h
ret
loc_7f48ec:
push edi
push esi
call near ptr rwImageCopy?3
push edi
call near ptr _Z14RwImageDestroyP7RwImage
mov edi, dword ptr [esp + 04640h]
add esp, 0Ch
loc_7f4903:
mov edx, dword ptr [edi]
mov eax, dword ptr [ebp]
push 020h
push edx
push eax
call near ptr _Z13RwImageCreateiii
mov ebp, eax
add esp, 0Ch
test ebp, ebp
jne short loc_7f4930
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04610h
ret
loc_7f4930:
push ebp
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_7f4959
push ebp
call near ptr _Z14RwImageDestroyP7RwImage
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 04610h
ret
loc_7f4959:
push esi
push ebp
call near ptr _RwImageResample
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 0Ch
cmp ebx, 4
mov esi, ebp
jne near ptr loc_7f4a17
lea ecx, [esp + 0618h]
push ecx
call near ptr _RwPalQuantInit
add esp, 4
test eax, eax
je near ptr loc_7f4ac7
push 03F800000h
lea edx, [esp + 061Ch]
push ebp
push edx
call near ptr _RwPalQuantAddImage
lea eax, [esp + 0624h]
lea ecx, [esp + 0224h]
push eax
push 010h
push ecx
call near ptr _RwPalQuantResolvePalette
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 4]
push ebx
push edx
push eax
call near ptr _Z13RwImageCreateiii
mov ebx, eax
add esp, 024h
test ebx, ebx
je near ptr loc_7f4ac7
push ebx
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov edx, dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 010h]
lea ecx, [esp + 061Ch]
push ebp
push ecx
mov ecx, dword ptr [ebx + 014h]
push 0
push edx
push eax
push ecx
call near ptr _RwPalQuantMatchImage
mov edi, dword ptr [ebx + 018h]
mov ecx, 010h
lea esi, [esp + 0234h]
push ebp
rep movsd
call near ptr _Z14RwImageDestroyP7RwImage
lea edx, [esp + 0638h]
push edx
jmp near ptr loc_7f4abd
loc_7f4a17:
cmp ebx, 8
jne near ptr loc_7f4ac7
lea eax, [esp + 0618h]
push eax
call near ptr _RwPalQuantInit
add esp, 4
test eax, eax
je near ptr loc_7f4ac7
push 03F800000h
lea ecx, [esp + 061Ch]
push ebp
push ecx
call near ptr _RwPalQuantAddImage
lea edx, [esp + 0624h]
lea eax, [esp + 0224h]
push edx
push 0100h
push eax
call near ptr _RwPalQuantResolvePalette
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 4]
push ebx
push ecx
push edx
call near ptr _Z13RwImageCreateiii
mov ebx, eax
add esp, 024h
test ebx, ebx
je short loc_7f4ac7
push ebx
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov ecx, dword ptr [ebx + 0Ch]
mov edx, dword ptr [ebx + 010h]
lea eax, [esp + 061Ch]
push ebp
push eax
mov eax, dword ptr [ebx + 014h]
push 0
push ecx
push edx
push eax
call near ptr _RwPalQuantMatchImage
mov edi, dword ptr [ebx + 018h]
mov ecx, 0100h
lea esi, [esp + 0234h]
push ebp
rep movsd
call near ptr _Z14RwImageDestroyP7RwImage
lea ecx, [esp + 0638h]
push ecx
loc_7f4abd:
mov esi, ebx
call near ptr _RwPalQuantTerm
add esp, 024h
loc_7f4ac7:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 04610h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
