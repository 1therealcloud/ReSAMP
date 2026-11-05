.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV23CEventCopCarBeingStolen:byte
extern _eh_handler_4b1740:near
public _ZN23CEventCopCarBeingStolenC2EP4CPedP8CVehicle
public loc_4b1793
public loc_4b179f
.text segment byte public use32 'CODE'
_ZN23CEventCopCarBeingStolenC2EP4CPedP8CVehicle:
push -1
push offset _eh_handler_4b1740
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 4], 0
mov byte ptr [esi + 8], 0
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
mov edx, dword ptr [esp + 020h]
lea eax, [esi + 0Ch]
lea edi, [esi + 010h]
mov dword ptr [esp + 014h], 0
mov dword ptr [esi], offset _ZTV23CEventCopCarBeingStolen
mov dword ptr [eax], ecx
mov dword ptr [edi], edx
je short loc_4b1793
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b1793:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_4b179f
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b179f:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
