.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV30CTaskSimpleCarSetPedInAsDriver:byte
extern _eh_handler_6470e0:near
public _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar
public loc_647138
.text segment byte public use32 'CODE'
_ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar:
push -1
push offset _eh_handler_6470e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 020h]
xor eax, eax
cmp ecx, eax
lea edx, [esi + 010h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esi], offset _ZTV30CTaskSimpleCarSetPedInAsDriver
mov byte ptr [esi + 8], al
mov dword ptr [esi + 0Ch], eax
mov dword ptr [edx], ecx
mov dword ptr [esi + 014h], edi
mov byte ptr [esi + 018h], al
mov byte ptr [esi + 019h], al
mov byte ptr [esi + 01Ah], al
je short loc_647138
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_647138:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h
.text ends
end
