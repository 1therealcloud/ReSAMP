.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDraggedOutCar__ctor:near
extern CEventDraggedOutCar__dtor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _eh_handler_64f600:near
public _sub_64F600
.text segment byte public use32 'CODE'
_sub_64F600:
push -1
push offset _eh_handler_64f600
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 020h
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
push esi
mov esi, dword ptr [eax + 0460h]
push 1
push ecx
push eax
lea ecx, [esp + 010h]
call near ptr CEventDraggedOutCar__ctor
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 8]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 034h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 4]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr CEventDraggedOutCar__dtor
mov ecx, dword ptr [esp + 024h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
