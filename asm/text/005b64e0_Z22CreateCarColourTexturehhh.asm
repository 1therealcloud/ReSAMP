.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
public _Z22CreateCarColourTexturehhh
public loc_5b6510
.text segment byte public use32 'CODE'
_Z22CreateCarColourTexturehhh:
sub esp, 010h
push ebx
push ebp
push esi
push edi
push 020h
push 2
push 2
call near ptr _Z13RwImageCreateiii
push 0
push 010h
mov esi, eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov dl, byte ptr [esp + 040h]
mov ebp, eax
add esp, 014h
lea eax, [ebp + 2]
mov ecx, 4
mov edi, edi
loc_5b6510:
mov bl, byte ptr [esp + 024h]
mov byte ptr [eax - 2], bl
mov bl, byte ptr [esp + 028h]
mov byte ptr [eax - 1], bl
mov byte ptr [eax], dl
mov byte ptr [eax + 1], 0FFh
add eax, 4
dec ecx
jne short loc_5b6510
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 028h]
push eax
push 4
push esi
mov dword ptr [esi + 014h], ebp
mov dword ptr [esi + 010h], 8
call near ptr _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
push ecx
mov ecx, dword ptr [esp + 038h]
push edx
push eax
push ecx
call near ptr _Z14RwRasterCreateiiii
mov edi, eax
push esi
push edi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
push esi
call near ptr _Z14RwImageDestroyP7RwImage
push ebp
call near ptr _ZN10CMemoryMgr4FreeEPv
push edi
call near ptr _Z15RwTextureCreateP8RwRaster
add esp, 03Ch
pop edi
pop esi
pop ebp
mov byte ptr [eax + 010h], 040h
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
