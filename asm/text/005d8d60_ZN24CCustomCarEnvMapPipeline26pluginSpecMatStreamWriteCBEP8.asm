.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
extern strncpy:near
public _ZN24CCustomCarEnvMapPipeline26pluginSpecMatStreamWriteCBEP8RwStreamiPKvii
public loc_5d8dab
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline26pluginSpecMatStreamWriteCBEP8RwStreamiPKvii:
sub esp, 01Ch
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
mov edx, dword ptr [ecx + eax*1]
push edi
xor eax, eax
test edx, edx
mov ecx, 6
lea edi, [esp + 8]
mov dword ptr [esp + 4], 0
rep stosd
pop edi
je short loc_5d8dab
mov eax, dword ptr [edx]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov edx, dword ptr [edx + 4]
test edx, edx
je short loc_5d8dab
push 018h
add edx, 010h
push edx
lea ecx, [esp + 0Ch]
push ecx
call near ptr strncpy
add esp, 0Ch
loc_5d8dab:
mov edx, dword ptr [esp + 024h]
push esi
mov esi, dword ptr [esp + 024h]
push edx
lea eax, [esp + 8]
push eax
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
mov eax, esi
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
