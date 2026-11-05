.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z18RwTextureSetRasterP9RwTextureP8RwRaster
public loc_7f35f4
.text segment byte public use32 'CODE'
_Z18RwTextureSetRasterP9RwTextureP8RwRaster:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7f35f4
push esi
mov esi, dword ptr [esp + 8]
push 0
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 068h]
add esp, 0Ch
neg eax
sbb eax, eax
and eax, esi
pop esi
ret
loc_7f35f4:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 0
ret
db 090h
.text ends
end
