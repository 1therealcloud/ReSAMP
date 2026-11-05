.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV23CEventCopCarBeingStolen:byte
extern _ZTV6CEvent:byte
extern _eh_handler_4b17f0:near
public _ZN23CEventCopCarBeingStolenD2Ev
public loc_4b182b
public loc_4b183b
.text segment byte public use32 'CODE'
_ZN23CEventCopCarBeingStolenD2Ev:
push -1
push offset _eh_handler_4b17f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV23CEventCopCarBeingStolen
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_4b182b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4b182b:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
je short loc_4b183b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4b183b:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
