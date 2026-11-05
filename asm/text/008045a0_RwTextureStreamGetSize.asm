.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetSize:near
extern __rwStringStreamGetSize:near
extern _textureTKList:byte
public _RwTextureStreamGetSize
.text segment byte public use32 'CODE'
_RwTextureStreamGetSize:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea eax, [edi + 010h]
push eax
call near ptr __rwStringStreamGetSize
lea ecx, [edi + 030h]
mov esi, eax
push ecx
add esi, 01Ch
call near ptr __rwStringStreamGetSize
push edi
push offset _textureTKList
lea esi, [esi + eax*1 + 0Ch]
call near ptr __rwPluginRegistryGetSize
add esp, 010h
lea eax, [eax + esi*1 + 0Ch]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
