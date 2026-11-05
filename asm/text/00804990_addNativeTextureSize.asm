.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwPluginRegistryGetSize:near
extern _textureTKList:byte
public _addNativeTextureSize
public loc_8049b9
.text segment byte public use32 'CODE'
_addNativeTextureSize:
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
mov edi, dword ptr [esp + 8]
push 0
lea eax, [esp + 0Ch]
push edi
push eax
call dword ptr [ecx + 0ACh]
add esp, 0Ch
test eax, eax
jne short loc_8049b9
mov edx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr [edx + 4], eax
ret
loc_8049b9:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
add eax, 0Ch
push edi
push offset _textureTKList
add dword ptr [esi], eax
call near ptr __rwPluginRegistryGetSize
mov ecx, dword ptr [esi]
add eax, 0Ch
add esp, 8
add ecx, eax
mov dword ptr [esi], ecx
mov eax, edi
pop esi
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
