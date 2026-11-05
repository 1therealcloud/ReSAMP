.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
public _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
public loc_74dbcd
public loc_74dbe0
.text segment byte public use32 'CODE'
_Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_74dbcd
inc dword ptr [edi + 054h]
loc_74dbcd:
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
test eax, eax
je short loc_74dbe0
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_74dbe0:
mov dword ptr [esi], edi
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
