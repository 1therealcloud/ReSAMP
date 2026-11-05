.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV6CEvent:byte
extern _eh_handler_4b2470:near
extern unk_85b800:byte
public CEventPlayerCommand__dtor
public loc_4b24ab
.text segment byte public use32 'CODE'
CEventPlayerCommand__dtor:
push -1
push offset _eh_handler_4b2470
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset unk_85b800
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
lea eax, [esi + 018h]
mov dword ptr [esp + 010h], 0
je short loc_4b24ab
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4b24ab:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
