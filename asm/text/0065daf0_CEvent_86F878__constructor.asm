.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CEventC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_65daf0:near
extern _vmt_CEvent_86F878:byte
public _CEvent_86F878__constructor
public loc_65db3a
.text segment byte public use32 'CODE'
_CEvent_86F878__constructor:
push -1
push offset _eh_handler_65daf0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN6CEventC2Ev
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov edx, dword ptr [esp + 01Ch]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _vmt_CEvent_86F878
mov dword ptr [eax], ecx
mov dword ptr [esi + 010h], edx
je short loc_65db3a
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65db3a:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
