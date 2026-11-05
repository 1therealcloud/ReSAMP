.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV25CEventGotKnockedOverByCar:byte
extern _ZTV6CEvent:byte
extern _eh_handler_4b1c10:near
public _ZN25CEventGotKnockedOverByCarD2Ev
public loc_4b1c4b
.text segment byte public use32 'CODE'
_ZN25CEventGotKnockedOverByCarD2Ev:
push -1
push offset _eh_handler_4b1c10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV25CEventGotKnockedOverByCar
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
je short loc_4b1c4b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4b1c4b:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
