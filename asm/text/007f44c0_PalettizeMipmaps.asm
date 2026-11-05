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
extern __chkstk:near
public _PalettizeMipmaps
public loc_7f44fb
public loc_7f4522
public loc_7f4533
public loc_7f453b
public loc_7f4553
public loc_7f455b
public loc_7f4597
public loc_7f45a8
public loc_7f45b5
public loc_7f45bb
public loc_7f45d7
public loc_7f4601
public loc_7f4667
public loc_7f4673
.text segment byte public use32 'CODE'
_PalettizeMipmaps:
mov eax, 04010h
call near ptr __chkstk
push ebx
push ebp
mov ebp, dword ptr [esp + 04024h]
push esi
push edi
mov edi, dword ptr [esp + 04030h]
mov eax, dword ptr [ebp]
mov dword ptr [esp + 014h], eax
mov esi, dword ptr [eax + 018h]
test esi, esi
je near ptr loc_7f4597
mov eax, 1
cmp edi, eax
mov dword ptr [esp + 010h], eax
jle short loc_7f455b
loc_7f44fb:
mov eax, dword ptr [ebp + eax*4]
test esi, esi
mov ebx, dword ptr [eax + 018h]
je short loc_7f4553
test ebx, ebx
je short loc_7f4553
mov ecx, dword ptr [esp + 04034h]
mov edx, 1
shl edx, cl
xor edi, edi
test edx, edx
jle short loc_7f453b
mov eax, esi
sub ebx, esi
loc_7f4522:
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [ebx + eax*1]
jne short loc_7f4533
inc edi
add eax, 4
cmp edi, edx
jl short loc_7f4522
jmp short loc_7f453b
loc_7f4533:
mov dword ptr [esp + 010h], 040h
loc_7f453b:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 04030h]
inc eax
mov edi, ecx
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl short loc_7f44fb
jmp short loc_7f455b
loc_7f4553:
mov dword ptr [esp + 010h], 040h
loc_7f455b:
cmp dword ptr [esp + 010h], edi
jne short loc_7f4597
mov eax, dword ptr [esp + 014h]
mov edx, 1
mov edi, dword ptr [esp + 04024h]
mov ecx, dword ptr [eax + 0Ch]
mov eax, 1
shl edx, cl
shl edx, 2
mov ecx, edx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
pop edi
pop esi
pop ebp
pop ebx
add esp, 04010h
ret
loc_7f4597:
lea eax, [esp + 018h]
push eax
call near ptr _RwPalQuantInit
add esp, 4
test eax, eax
jne short loc_7f45b5
loc_7f45a8:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 04010h
ret
loc_7f45b5:
xor esi, esi
test edi, edi
jle short loc_7f45d7
loc_7f45bb:
mov ecx, dword ptr [ebp + esi*4]
push 03F800000h
lea edx, [esp + 01Ch]
push ecx
push edx
call near ptr _RwPalQuantAddImage
add esp, 0Ch
inc esi
cmp esi, edi
jl short loc_7f45bb
loc_7f45d7:
mov ecx, dword ptr [esp + 04034h]
mov edx, 1
shl edx, cl
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esp + 04028h]
push edx
push eax
call near ptr _RwPalQuantResolvePalette
add esp, 0Ch
xor ebx, ebx
test edi, edi
jle short loc_7f4673
loc_7f4601:
mov edi, dword ptr [ebp + ebx*4]
mov ecx, dword ptr [esp + 04034h]
push ecx
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edi + 4]
push edx
push eax
call near ptr _Z13RwImageCreateiii
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_7f45a8
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 010h]
lea ecx, [esp + 01Ch]
push edi
push ecx
mov ecx, dword ptr [esi + 014h]
push 0
push edx
push eax
push ecx
call near ptr _RwPalQuantMatchImage
mov edx, dword ptr [esp + 04040h]
mov eax, dword ptr [esp + 04044h]
add esp, 01Ch
mov dword ptr [esi + 018h], edx
cmp edi, eax
mov dword ptr [ebp + ebx*4], esi
je short loc_7f4667
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
loc_7f4667:
mov eax, dword ptr [esp + 04030h]
inc ebx
cmp ebx, eax
jl short loc_7f4601
loc_7f4673:
lea eax, [esp + 018h]
push eax
call near ptr _RwPalQuantTerm
add esp, 4
mov eax, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 04010h
ret
.text ends
end
