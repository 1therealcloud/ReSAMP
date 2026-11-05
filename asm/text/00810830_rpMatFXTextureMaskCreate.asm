.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwImageApplyMask:near
extern _RwImageResample:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
extern _Z15RwImageMakeMaskP7RwImage:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _Z20RwImageSetFromRasterP7RwImageP8RwRaster:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_:near
public __rpMatFXTextureMaskCreate
public loc_8108ab
public loc_8108c9
public loc_8108cf
public loc_8108eb
public loc_8108f0
public loc_8108fc
public loc_810923
public loc_810927
public loc_810966
public loc_810969
public loc_810978
public loc_8109b4
public loc_8109b7
public loc_810a37
public loc_810a44
public loc_810a48
public loc_810a57
public loc_810a59
public loc_810a6c
public loc_810a77
.text segment byte public use32 'CODE'
__rpMatFXTextureMaskCreate:
sub esp, 038h
mov eax, dword ptr [esp + 040h]
push ebx
push ebp
push esi
mov ebp, dword ptr [eax]
push edi
push 020h
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
push ecx
push eax
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], ecx
call near ptr _Z13RwImageCreateiii
mov esi, eax
push esi
mov dword ptr [esp + 024h], esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
push ebp
push esi
call near ptr _Z20RwImageSetFromRasterP7RwImageP8RwRaster
mov eax, dword ptr [esp + 064h]
add esp, 018h
test eax, eax
push 020h
je short loc_8108ab
mov eax, dword ptr [eax]
mov dword ptr [esp + 014h], eax
mov ebx, dword ptr [eax + 010h]
mov edi, dword ptr [eax + 0Ch]
push ebx
push edi
call near ptr _Z13RwImageCreateiii
mov esi, eax
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov ecx, dword ptr [esp + 020h]
push ecx
push esi
call near ptr _Z20RwImageSetFromRasterP7RwImageP8RwRaster
add esp, 018h
jmp short loc_8108f0
loc_8108ab:
mov ebx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 0Ch]
push ebx
push edi
call near ptr _Z13RwImageCreateiii
mov esi, eax
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 010h
xor ecx, ecx
test ebx, ebx
jle short loc_8108f0
loc_8108c9:
xor eax, eax
test edi, edi
jle short loc_8108eb
loc_8108cf:
mov edx, dword ptr [esi + 010h]
mov ebp, dword ptr [esi + 014h]
imul edx, ecx
lea edx, [edx + eax*4]
inc eax
cmp eax, edi
mov dword ptr [edx + ebp*1], 0FFFFFFFFh
jl short loc_8108cf
mov ebp, dword ptr [esp + 018h]
loc_8108eb:
inc ecx
cmp ecx, ebx
jl short loc_8108c9
loc_8108f0:
cmp edi, dword ptr [esp + 01Ch]
jne short loc_8108fc
cmp ebx, dword ptr [esp + 020h]
je short loc_810923
loc_8108fc:
push 020h
push ebx
push edi
call near ptr _Z13RwImageCreateiii
mov edi, eax
push edi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov ebx, dword ptr [esp + 024h]
push ebx
push edi
call near ptr _RwImageResample
push ebx
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 01Ch
jmp short loc_810927
loc_810923:
mov edi, dword ptr [esp + 014h]
loc_810927:
push edi
call near ptr _Z15RwImageMakeMaskP7RwImage
push edi
push esi
call near ptr _RwImageApplyMask
lea eax, [esp + 020h]
lea ecx, [esp + 02Ch]
push eax
lea edx, [esp + 02Ch]
push ecx
lea eax, [esp + 02Ch]
push edx
push eax
push 4
push esi
call near ptr _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_
mov ebx, dword ptr [esp + 070h]
add esp, 024h
xor eax, eax
test ebx, ebx
je short loc_810966
mov ecx, dword ptr [esp + 010h]
mov ah, byte ptr [ecx + 023h]
jmp short loc_810969
loc_810966:
mov ah, byte ptr [ebp + 023h]
loc_810969:
test ah, ah
jns short loc_810978
mov eax, dword ptr [esp + 014h]
or ah, 090h
mov dword ptr [esp + 014h], eax
loc_810978:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
call near ptr _Z14RwRasterCreateiiii
mov ebp, eax
push esi
push ebp
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
push ebp
call near ptr _Z15RwTextureCreateP8RwRaster
mov ebp, dword ptr [esp + 06Ch]
add esp, 01Ch
test ebx, ebx
mov dword ptr [esp + 04Ch], eax
je short loc_8109b4
mov eax, dword ptr [ebx + 050h]
jmp short loc_8109b7
loc_8109b4:
mov eax, dword ptr [ebp + 050h]
loc_8109b7:
mov edx, eax
mov ecx, eax
shr eax, 8
shr edx, 0Ch
and eax, 0Fh
and edx, 0Fh
sub eax, edx
and ecx, 0FFh
neg eax
sbb eax, eax
push esi
not eax
and eax, edx
and eax, 0Fh
mov edx, eax
shl edx, 4
or edx, eax
mov eax, dword ptr [esp + 050h]
shl edx, 8
mov eax, dword ptr [eax + 050h]
xor ah, ah
or edx, eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [eax + 050h], edx
mov byte ptr [eax + 050h], cl
call near ptr _Z14RwImageDestroyP7RwImage
push edi
call near ptr _Z14RwImageDestroyP7RwImage
mov ecx, 7
xor eax, eax
lea edi, [esp + 031h]
mov byte ptr [esp + 030h], 0
rep stosd
stosw
stosb
add esp, 8
xor edi, edi
test ebx, ebx
lea edx, [esp + 028h]
je short loc_810a37
add ebx, 010h
add ebp, 010h
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 024h], ebp
jmp short loc_810a48
loc_810a37:
add ebp, 010h
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 020h], ebp
jmp short loc_810a48
loc_810a44:
mov ebp, dword ptr [esp + 024h]
loc_810a48:
mov ecx, dword ptr [esp + 020h]
cmp byte ptr [ecx], 0
jne short loc_810a57
cmp byte ptr [ebp], 0
je short loc_810a77
loc_810a57:
xor esi, esi
loc_810a59:
mov eax, dword ptr [esp + esi*4 + 020h]
mov cl, byte ptr [eax]
test cl, cl
je short loc_810a6c
mov byte ptr [edx], cl
inc edx
inc eax
inc edi
mov dword ptr [esp + esi*4 + 020h], eax
loc_810a6c:
inc esi
cmp esi, 2
jl short loc_810a59
cmp edi, 01Eh
jl short loc_810a44
loc_810a77:
mov esi, dword ptr [esp + 04Ch]
mov byte ptr [edx], 0
lea edx, [esp + 028h]
push edx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
