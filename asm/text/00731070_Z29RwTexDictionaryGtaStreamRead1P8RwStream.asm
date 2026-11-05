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
extern unk_8d6088:byte
extern unk_c87fe8:byte
public _Z29RwTexDictionaryGtaStreamRead1P8RwStream
public loc_7310b6
public loc_7310bd
public loc_7310e0
public loc_731110
public loc_731129
public loc_73113f
.text segment byte public use32 'CODE'
_Z29RwTexDictionaryGtaStreamRead1P8RwStream:
sub esp, 0Ch
push edi
mov edi, dword ptr [esp + 014h]
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 0Ch]
push ecx
push 1
push edi
mov dword ptr ds:[unk_8d6088], 0
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_7310b6
mov edx, dword ptr [esp + 8]
push edx
lea eax, [esp + 8]
push eax
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 014h]
add esp, 0Ch
cmp eax, ecx
je short loc_7310bd
loc_7310b6:
xor eax, eax
pop edi
add esp, 0Ch
ret
loc_7310bd:
push esi
call near ptr _Z21RwTexDictionaryCreatev
mov esi, eax
test esi, esi
je short loc_73113f
mov ax, word ptr [esp + 8]
movzx edx, ax
mov ecx, edx
shr ecx, 1
cmp edx, ecx
mov dword ptr ds:[unk_8d6088], ecx
jle short loc_731110
nop
loc_7310e0:
push edi
call near ptr _Z22RwTextureGtaStreamReadP8RwStream
add esp, 4
test eax, eax
je short loc_731129
push eax
push esi
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
mov ax, word ptr [esp + 010h]
mov edx, dword ptr ds:[unk_8d6088]
add esp, 8
dec ax
movzx ecx, ax
cmp ecx, edx
mov word ptr [esp + 8], ax
jg short loc_7310e0
loc_731110:
movzx edx, ax
mov eax, dword ptr [edi + 0Ch]
mov dword ptr ds:[unk_c87fe8], eax
mov eax, esi
pop esi
mov dword ptr ds:[unk_8d6088], edx
pop edi
add esp, 0Ch
ret
loc_731129:
push 0
push offset _Z14destroyTextureP9RwTexturePv
push esi
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
push esi
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
add esp, 010h
loc_73113f:
pop esi
xor eax, eax
pop edi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
