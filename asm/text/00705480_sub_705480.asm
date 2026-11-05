.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z18RwTextureSetRasterP9RwTextureP8RwRaster:near
public _sub_705480
.text segment byte public use32 'CODE'
_sub_705480:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 060h]
push edi
mov edi, dword ptr [ecx + 0Ch]
push ecx
mov dword ptr [eax + 060h], 0
call near ptr _Z15RwRasterDestroyP8RwRaster
push 5
push 0
push edi
push edi
call near ptr _Z14RwRasterCreateiiii
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 060h], eax
mov edx, dword ptr [esi + 4]
push eax
push edx
call near ptr _Z18RwTextureSetRasterP9RwTextureP8RwRaster
add esp, 01Ch
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
