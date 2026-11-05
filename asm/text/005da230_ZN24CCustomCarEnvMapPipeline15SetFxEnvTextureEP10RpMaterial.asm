.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CustomEnvMapPipeMatData__release:near
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
extern _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv:near
extern fZero:byte
extern unk_859a3c:byte
extern unk_c02d1c:byte
extern unk_c02d20:byte
extern unk_c9ab74:byte
public _ZN24CCustomCarEnvMapPipeline15SetFxEnvTextureEP10RpMaterialP9RwTexture
public loc_5da279
public loc_5da295
public loc_5da2bb
public loc_5da2da
public loc_5da2dd
public loc_5da2ec
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline15SetFxEnvTextureEP10RpMaterialP9RwTexture:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + edi*1]
cmp ecx, offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
lea esi, [eax + edi*1]
jne short loc_5da279
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
call near ptr _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv
test eax, eax
mov dword ptr [esi], eax
je near ptr loc_5da2ec
mov ecx, eax
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE]
mov edx, ecx
mov dword ptr [edx], eax
mov eax, dword ptr ds:[unk_c02d1c]
mov dword ptr [edx + 4], eax
mov eax, dword ptr ds:[unk_c02d20]
mov dword ptr [edx + 8], eax
loc_5da279:
test ecx, ecx
je short loc_5da2ec
mov eax, dword ptr [esp + 010h]
test eax, eax
jne short loc_5da2da
test edi, edi
je short loc_5da295
mov edx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [edx + edi*1]
mov eax, dword ptr [eax + 4]
loc_5da295:
test eax, eax
mov dword ptr [ecx + 8], eax
je short loc_5da2bb
movzx edx, byte ptr [ecx + 4]
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859a3c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5da2dd
loc_5da2bb:
push ecx
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
call near ptr CPool_CustomEnvMapPipeMatData__release
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov dword ptr [eax + edi*1], offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
mov ecx, offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
jmp short loc_5da2dd
loc_5da2da:
mov dword ptr [ecx + 8], eax
loc_5da2dd:
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_5da2ec
mov byte ptr [eax + 051h], 011h
mov byte ptr [eax + 050h], 2
loc_5da2ec:
pop edi
pop esi
ret
db 090h
.text ends
end
