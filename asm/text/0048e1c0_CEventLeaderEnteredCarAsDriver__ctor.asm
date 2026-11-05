.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventLeaderEnteredCarAsDriver:byte
extern _eh_handler_48e1c0:near
public CEventLeaderEnteredCarAsDriver__ctor
public loc_48e203
.text segment byte public use32 'CODE'
CEventLeaderEnteredCarAsDriver__ctor:
push -1
push offset _eh_handler_48e1c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN22CEventEditableResponseC2Ev
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CEventLeaderEnteredCarAsDriver
mov dword ptr [eax], ecx
je short loc_48e203
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_48e203:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
