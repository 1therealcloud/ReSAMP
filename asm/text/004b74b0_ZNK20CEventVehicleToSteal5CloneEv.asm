.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN20CEventVehicleToStealC2EP8CVehicle:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _eh_handler_4b74b0:near
public _ZNK20CEventVehicleToSteal5CloneEv
public loc_4b74ff
.text segment byte public use32 'CODE'
_ZNK20CEventVehicleToSteal5CloneEv:
push -1
push offset _eh_handler_4b74b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4b74ff
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN20CEventVehicleToStealC2EP8CVehicle
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4b74ff:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
