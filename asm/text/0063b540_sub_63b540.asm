.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarSetPedInVehicle__ctor:near
extern CTaskSimpleCarSetPedInVehicle__dtor:near
extern CTaskSimpleCarSetPedInVehicle__m1C:near
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _eh_handler_63b540:near
public sub_63b540
.text segment byte public use32 'CODE'
sub_63b540:
push -1
push offset _eh_handler_63b540
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 038h
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push 1
push 8
push eax
lea ecx, [esp + 014h]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov edi, dword ptr [esp + 050h]
push edi
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 04Ch], 0
mov byte ptr [esp + 01Dh], 1
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
mov ecx, dword ptr [esi + 0Ch]
push 0
push 8
push ecx
lea ecx, [esp + 02Ch]
call near ptr CTaskSimpleCarSetPedInVehicle__ctor
push edi
lea ecx, [esp + 024h]
mov byte ptr [esp + 04Ch], 1
mov byte ptr [esp + 040h], 1
call near ptr CTaskSimpleCarSetPedInVehicle__m1C
lea ecx, [esp + 020h]
mov byte ptr [esp + 048h], 0
call near ptr CTaskSimpleCarSetPedInVehicle__dtor
lea ecx, [esp + 8]
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
mov ecx, dword ptr [esp + 040h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
db 090h
.text ends
end
