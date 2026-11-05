.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDeath__ctor:near
extern _CEvent_85ADC0__destructor:near
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN6CStats13IncrementStatEtf:near
extern _eh_handler_62ff70:near
public CTask_86DE54__m1C
public loc_62ffc8
public loc_62ffe8
.text segment byte public use32 'CODE'
CTask_86DE54__m1C:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_62ff70
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push esi
mov esi, dword ptr [esp + 028h]
push 036h
mov ecx, esi
call near ptr _ZN4CPed11SetPedStateE9ePedState
mov ecx, dword ptr [esi + 046Ch]
and ecx, 0FFFFFDFFh
push -1
mov dword ptr [esi + 046Ch], ecx
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
jne short loc_62ffc8
push 03F800000h
push 0AAh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_62ffc8:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
jne short loc_62ffe8
mov eax, dword ptr [esi + 058Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 048h
mov byte ptr [eax + 036h], cl
loc_62ffe8:
push 1
lea ecx, [esp + 8]
call near ptr CEventDeath__ctor
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 8]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 028h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 4]
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _CEvent_85ADC0__destructor
mov ecx, dword ptr [esp + 018h]
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
