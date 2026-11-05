.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RtPNGImageWrite:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z20RwImageSetFromRasterP7RwImageP8RwRaster:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
public _Z11WriteRasterP8RwRasterPKc
.text segment byte public use32 'CODE'
_Z11WriteRasterP8RwRasterPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [edi + 0Ch]
push eax
push ecx
push edx
call near ptr _Z13RwImageCreateiii
mov esi, eax
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
push edi
push esi
call near ptr _Z20RwImageSetFromRasterP7RwImageP8RwRaster
mov eax, dword ptr [esp + 028h]
push eax
push esi
call near ptr RtPNGImageWrite
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 024h
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
