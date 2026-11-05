.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterCreateiiii:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z15RwTextureCreateP8RwRaster:near
public _ZN15CClothesBuilder11CopyTextureEP9RwTexture
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder11CopyTextureEP9RwTexture:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax]
movzx eax, byte ptr [ebx + 023h]
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ebx + 010h]
push ebp
and eax, 0FFFFFF6Fh
push esi
shl eax, 8
push edi
or eax, 4
push eax
mov eax, dword ptr [ebx + 0Ch]
push ecx
push edx
push eax
call near ptr _Z14RwRasterCreateiiii
push 2
push 0
push ebx
mov ebp, eax
call near ptr _Z12RwRasterLockP8RwRasterhi
push 1
push 0
push ebp
mov esi, eax
call near ptr _Z12RwRasterLockP8RwRasterhi
mov ecx, dword ptr [ebx + 018h]
imul ecx, dword ptr [ebx + 010h]
mov edx, ecx
shr ecx, 2
mov edi, eax
rep movsd
mov ecx, edx
and ecx, 3
push ebx
rep movsb
call near ptr _Z14RwRasterUnlockP8RwRaster
push ebp
call near ptr _Z14RwRasterUnlockP8RwRaster
push ebp
call near ptr _Z15RwTextureCreateP8RwRaster
add esp, 034h
pop edi
pop esi
pop ebp
mov byte ptr [eax + 050h], 2
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
