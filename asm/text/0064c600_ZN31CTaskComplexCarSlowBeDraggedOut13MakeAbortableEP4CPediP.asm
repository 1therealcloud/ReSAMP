.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN34CTaskSimpleCarSetPedSlowDraggedOut10ProcessPedEP4CPed:near
extern _ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei:near
extern _ZN34CTaskSimpleCarSetPedSlowDraggedOutD2Ev:near
extern _eh_handler_64c600:near
public _ZN31CTaskComplexCarSlowBeDraggedOut13MakeAbortableEP4CPediPK6CEvent
public loc_64c682
.text segment byte public use32 'CODE'
_ZN31CTaskComplexCarSlowBeDraggedOut13MakeAbortableEP4CPediPK6CEvent:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_64c600
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 010h
cmp eax, 2
push esi
mov esi, ecx
jne short loc_64c682
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
mov edi, dword ptr [esp + 028h]
push edx
push 2
push edi
call dword ptr [eax + 018h]
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
lea ecx, [esp + 010h]
call near ptr _ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei
push edi
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 024h], 0
call near ptr _ZN34CTaskSimpleCarSetPedSlowDraggedOut10ProcessPedEP4CPed
lea ecx, [esp + 8]
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN34CTaskSimpleCarSetPedSlowDraggedOutD2Ev
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 0Ch
loc_64c682:
mov ecx, dword ptr [esp + 014h]
xor al, al
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
