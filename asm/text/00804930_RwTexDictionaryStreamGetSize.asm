.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern __rwPluginRegistryGetSize:near
extern _addNativeTextureSize:near
extern _texDictTKList:byte
public _RwTexDictionaryStreamGetSize
public loc_80496a
.text segment byte public use32 'CODE'
_RwTexDictionaryStreamGetSize:
sub esp, 8
db 08Dh,044h,024h,00h ; lea eax, [esp]
push esi
mov esi, dword ptr [esp + 010h]
push eax
push offset _addNativeTextureSize
push esi
mov dword ptr [esp + 010h], 010h
mov dword ptr [esp + 014h], 1
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
mov eax, dword ptr [esp + 014h]
add esp, 0Ch
test eax, eax
jne short loc_80496a
xor eax, eax
pop esi
add esp, 8
ret
loc_80496a:
push esi
push offset _texDictTKList
call near ptr __rwPluginRegistryGetSize
mov ecx, dword ptr [esp + 0Ch]
add esp, 8
lea eax, [ecx + eax*1 + 0Ch]
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
