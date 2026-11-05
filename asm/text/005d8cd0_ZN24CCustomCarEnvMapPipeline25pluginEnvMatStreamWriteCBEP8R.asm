.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern sub_5d8c50:near
public _ZN24CCustomCarEnvMapPipeline25pluginEnvMatStreamWriteCBEP8RwStreamiPKvii
public loc_5d8ceb
public loc_5d8ced
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline25pluginEnvMatStreamWriteCBEP8RwStreamiPKvii:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + eax*1]
sub esp, 018h
test eax, eax
push esi
lea edx, [esp + 4]
push edx
je short loc_5d8ceb
push eax
jmp short loc_5d8ced
loc_5d8ceb:
push 0
loc_5d8ced:
call near ptr sub_5d8c50
mov eax, dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 028h]
push eax
lea ecx, [esp + 010h]
push ecx
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 014h
mov eax, esi
pop esi
add esp, 018h
ret
.text ends
end
