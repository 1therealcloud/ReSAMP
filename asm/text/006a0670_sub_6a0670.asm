.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamage__ctor:near
extern _ZN6CEventnwEj:near
extern _eh_handler_6a0670:near
extern _vmt_CEvent_8710D0:byte
public sub_6a0670
public loc_6a06bf
.text segment byte public use32 'CODE'
sub_6a0670:
push -1
push offset _eh_handler_6a0670
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_6a06bf
mov eax, dword ptr [edi + 01Ch]
mov ecx, dword ptr [edi + 018h]
mov edx, dword ptr [edi + 014h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr CEventVehicleDamage__ctor
mov dword ptr [esi], offset _vmt_CEvent_8710D0
mov eax, esi
loc_6a06bf:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
