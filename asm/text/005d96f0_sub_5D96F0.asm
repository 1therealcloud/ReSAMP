.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CustomEnvMapPipeAtmData__allocate:near
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline24ms_envMapAtmPluginOffsetE:byte
public _sub_5D96F0
public loc_5d9717
public loc_5d972b
.text segment byte public use32 'CODE'
_sub_5D96F0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24ms_envMapAtmPluginOffsetE]
push esi
lea esi, [ecx + eax*1]
mov eax, dword ptr [esi]
test eax, eax
jne short loc_5d972b
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE]
call near ptr CPool_CustomEnvMapPipeAtmData__allocate
test eax, eax
mov dword ptr [esi], eax
jne short loc_5d9717
pop esi
ret
loc_5d9717:
mov dword ptr [eax], 0
mov dword ptr [eax + 8], 0
mov dword ptr [eax + 4], 0
loc_5d972b:
pop esi
ret
db 090h,090h,090h
.text ends
end
