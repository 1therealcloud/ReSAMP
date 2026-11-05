.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z15RwImageMakeMaskP7RwImage:near
extern _Z20RwImageSetFromRasterP7RwImageP8RwRaster:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern _ZN13CShadowCamera12InvertRasterEv:near
public _ZN13CShadowCamera21ApplyAlphaMapToRasterEv
public loc_705f43
public loc_705f44
.text segment byte public use32 'CODE'
_ZN13CShadowCamera21ApplyAlphaMapToRasterEv:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx]
push edi
mov edi, dword ptr [eax + 060h]
test edi, edi
je short loc_705f44
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [edi + 0Ch]
push esi
push 020h
push ecx
push eax
call near ptr _Z13RwImageCreateiii
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_705f43
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
mov ecx, ebx
call near ptr _ZN13CShadowCamera12InvertRasterEv
push edi
push esi
call near ptr _Z20RwImageSetFromRasterP7RwImageP8RwRaster
push esi
call near ptr _Z15RwImageMakeMaskP7RwImage
push esi
push edi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 018h
loc_705f43:
pop esi
loc_705f44:
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
