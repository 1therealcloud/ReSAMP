.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV6CEvent:byte
extern __vt__CEventAttractor:byte
extern _eh_handler_4af400:near
public CEventAttractor__dtor
public loc_4af43b
.text segment byte public use32 'CODE'
CEventAttractor__dtor:
push -1
push offset _eh_handler_4af400
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CEventAttractor
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
lea eax, [esi + 018h]
mov dword ptr [esp + 010h], 0
je short loc_4af43b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4af43b:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
