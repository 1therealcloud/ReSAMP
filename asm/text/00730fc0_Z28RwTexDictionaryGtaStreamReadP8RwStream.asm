.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z14destroyTextureP9RwTexturePv:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z21RwTexDictionaryCreatev:near
extern _Z22RwTexDictionaryDestroyP15RwTexDictionary:near
extern _Z22RwTextureGtaStreamReadP8RwStream:near
extern _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
public _Z28RwTexDictionaryGtaStreamReadP8RwStream
public loc_730ffc
public loc_731003
public loc_731020
public loc_731044
public loc_73104c
public loc_731062
.text segment byte public use32 'CODE'
_Z28RwTexDictionaryGtaStreamReadP8RwStream:
sub esp, 0Ch
push edi
mov edi, dword ptr [esp + 014h]
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 0Ch]
push ecx
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_730ffc
mov edx, dword ptr [esp + 8]
push edx
lea eax, [esp + 8]
push eax
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 014h]
add esp, 0Ch
cmp eax, ecx
je short loc_731003
loc_730ffc:
xor eax, eax
pop edi
add esp, 0Ch
ret
loc_731003:
push esi
call near ptr _Z21RwTexDictionaryCreatev
mov esi, eax
test esi, esi
je short loc_731062
cmp word ptr [esp + 8], 0
je short loc_731044
jmp short loc_731020
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_731020:
dec word ptr [esp + 8]
push edi
call near ptr _Z22RwTextureGtaStreamReadP8RwStream
add esp, 4
test eax, eax
je short loc_73104c
push eax
push esi
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 8
cmp word ptr [esp + 8], 0
jne short loc_731020
loc_731044:
mov eax, esi
pop esi
pop edi
add esp, 0Ch
ret
loc_73104c:
push 0
push offset _Z14destroyTextureP9RwTexturePv
push esi
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
push esi
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
add esp, 010h
loc_731062:
pop esi
xor eax, eax
pop edi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
