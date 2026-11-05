.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTexDictionaryRemoveTexture:near
extern _Z16RwTextureDestroyP9RwTexture:near
public _Z32RemoveIfRefCountIsGreaterThanOneP9RwTexturePv
public loc_73169a
.text segment byte public use32 'CODE'
_Z32RemoveIfRefCountIsGreaterThanOneP9RwTexturePv:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 054h], 1
jle short loc_73169a
push esi
call near ptr _Z16RwTextureDestroyP9RwTexture
push esi
call near ptr _RwTexDictionaryRemoveTexture
add esp, 8
loc_73169a:
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
