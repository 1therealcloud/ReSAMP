.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _ZN24CCustomCarEnvMapPipeline11ObjPipelineE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE:byte
extern _ZdlPv:near
public _ZN24CCustomCarEnvMapPipeline11DestroyPipeEv
public loc_5da163
public loc_5da16d
public loc_5da176
public loc_5da1aa
public loc_5da1b4
public loc_5da1bd
public loc_5da1f1
public loc_5da1fb
public loc_5da204
public loc_5da222
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline11DestroyPipeEv:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
push ebx
push esi
xor ebx, ebx
cmp eax, ebx
push edi
mov esi, eax
je short loc_5da176
mov ecx, dword ptr [eax + 8]
cmp ecx, ebx
lea edi, [eax + 8]
jle short loc_5da16d
cmp byte ptr [eax + 010h], bl
je short loc_5da163
mov eax, dword ptr [eax]
push eax
call near ptr _ZdlPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdlPv
add esp, 8
loc_5da163:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [edi], ebx
mov dword ptr [esi + 0Ch], ebx
loc_5da16d:
push esi
call near ptr _ZdlPv
add esp, 4
loc_5da176:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE]
cmp eax, ebx
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE], ebx
mov esi, eax
je short loc_5da1bd
mov ecx, dword ptr [eax + 8]
cmp ecx, ebx
lea edi, [eax + 8]
jle short loc_5da1b4
cmp byte ptr [eax + 010h], bl
je short loc_5da1aa
mov edx, dword ptr [eax]
push edx
call near ptr _ZdlPv
mov eax, dword ptr [esi + 4]
push eax
call near ptr _ZdlPv
add esp, 8
loc_5da1aa:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [edi], ebx
mov dword ptr [esi + 0Ch], ebx
loc_5da1b4:
push esi
call near ptr _ZdlPv
add esp, 4
loc_5da1bd:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE]
cmp eax, ebx
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE], ebx
mov esi, eax
je short loc_5da204
mov ecx, dword ptr [eax + 8]
cmp ecx, ebx
lea edi, [eax + 8]
jle short loc_5da1fb
cmp byte ptr [eax + 010h], bl
je short loc_5da1f1
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZdlPv
mov edx, dword ptr [esi + 4]
push edx
call near ptr _ZdlPv
add esp, 8
loc_5da1f1:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [edi], ebx
mov dword ptr [esi + 0Ch], ebx
loc_5da1fb:
push esi
call near ptr _ZdlPv
add esp, 4
loc_5da204:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline11ObjPipelineE]
cmp eax, ebx
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE], ebx
je short loc_5da222
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline11ObjPipelineE], ebx
loc_5da222:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
