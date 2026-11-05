.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CustomSpecMapPipeMaterialData__constructor:near
extern _CPool_CustomEnvMapPipeAtmData__constructor:near
extern _CPool_CustomEnvMapPipeMatData__constructor:near
extern _IsEnvirinmentMappingSupprted:near
extern _ZN24CCustomCarEnvMapPipeline11ObjPipelineE:byte
extern _ZN24CCustomCarEnvMapPipeline23CreateCustomD3D9ObjPipeEv:near
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE:byte
extern _Znwj:near
extern _eh_handler_5da020:near
extern aCustomenvmap_0:byte
extern aCustomenvmappi:byte
extern aCustomspecmapp:byte
extern unk_c02cb0:byte
public _ZN24CCustomCarEnvMapPipeline10CreatePipeEv
public loc_5da04d
public loc_5da05e
public loc_5da09b
public loc_5da09d
public loc_5da0d7
public loc_5da0d9
public loc_5da113
public loc_5da115
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline10CreatePipeEv:
push -1
push offset _eh_handler_5da020
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
call near ptr _ZN24CCustomCarEnvMapPipeline23CreateCustomD3D9ObjPipeEv
test eax, eax
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline11ObjPipelineE], eax
je short loc_5da04d
call near ptr _IsEnvirinmentMappingSupprted
test eax, eax
jne short loc_5da05e
loc_5da04d:
xor eax, eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5da05e:
push edi
xor eax, eax
mov ecx, 01Ah
mov edi, offset unk_c02cb0
push 014h
rep stosd
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
pop edi
je short loc_5da09b
push offset aCustomenvmappi
push 01000h
mov ecx, eax
call near ptr _CPool_CustomEnvMapPipeMatData__constructor
jmp short loc_5da09d
loc_5da09b:
xor eax, eax
loc_5da09d:
push 014h
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE], eax
call near ptr _Znwj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_5da0d7
push offset aCustomenvmap_0
push 0400h
mov ecx, eax
call near ptr _CPool_CustomEnvMapPipeAtmData__constructor
jmp short loc_5da0d9
loc_5da0d7:
xor eax, eax
loc_5da0d9:
push 014h
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE], eax
call near ptr _Znwj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_5da113
push offset aCustomspecmapp
push 01000h
mov ecx, eax
call near ptr CPool_CustomSpecMapPipeMaterialData__constructor
jmp short loc_5da115
loc_5da113:
xor eax, eax
loc_5da115:
mov ecx, dword ptr [esp + 4]
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE], eax
mov eax, 1
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
