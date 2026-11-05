.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
extern _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv:near
extern sub_5d8be0:near
public _ZN24CCustomCarEnvMapPipeline24pluginEnvMatStreamReadCBEP8RwStreamiPvii
public loc_5d96bb
public loc_5d96ce
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline24pluginEnvMatStreamReadCBEP8RwStreamiPvii:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
sub esp, 024h
push ebx
push ebp
push esi
push edi
push eax
lea ecx, [esp + 020h]
push ecx
push edx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ebx, dword ptr [esp + 04Ch]
mov ebp, dword ptr [esp + 050h]
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
call near ptr sub_5d8be0
add esp, 014h
mov ecx, 3
mov edi, offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
lea esi, [esp + 010h]
xor edx, edx
repe cmpsd
je short loc_5d96bb
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
call near ptr _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv
test eax, eax
mov dword ptr [ebx + ebp*1], eax
jne short loc_5d96ce
loc_5d96bb:
mov eax, dword ptr [esp + 038h]
pop edi
pop esi
mov dword ptr [ebx + ebp*1], offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
pop ebp
pop ebx
add esp, 024h
ret
loc_5d96ce:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
pop edi
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 014h]
pop esi
mov dword ptr [eax + 4], edx
pop ebp
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 02Ch]
pop ebx
add esp, 024h
ret
db 090h,090h
.text ends
end
