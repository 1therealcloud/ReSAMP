.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z14destroyTextureP9RwTexturePv:near
extern _Z22RwTexDictionaryDestroyP15RwTexDictionary:near
extern _Z22RwTextureGtaStreamReadP8RwStream:near
extern _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern unk_8d6088:byte
extern unk_c87fe8:byte
public _Z29RwTexDictionaryGtaStreamRead2P8RwStreamP15RwTexDictionary
public loc_731177
public loc_7311a4
public loc_7311af
.text segment byte public use32 'CODE'
_Z29RwTexDictionaryGtaStreamRead2P8RwStreamP15RwTexDictionary:
mov eax, dword ptr ds:[unk_c87fe8]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 0Ch]
push edi
sub eax, ecx
push eax
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
mov eax, dword ptr ds:[unk_8d6088]
mov edi, dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_7311a4
loc_731177:
mov ecx, dword ptr ds:[unk_8d6088]
dec ecx
push esi
mov dword ptr ds:[unk_8d6088], ecx
call near ptr _Z22RwTextureGtaStreamReadP8RwStream
add esp, 4
test eax, eax
je short loc_7311af
push eax
push edi
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
mov eax, dword ptr ds:[unk_8d6088]
add esp, 8
test eax, eax
jne short loc_731177
loc_7311a4:
dec dword ptr ds:[unk_8d6088]
mov eax, edi
pop edi
pop esi
ret
loc_7311af:
push 0
push offset _Z14destroyTextureP9RwTexturePv
push edi
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
push edi
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
add esp, 010h
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
