.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV6CEvent:byte
extern __vt__CEventDraggedOutCar:byte
extern _eh_handler_4ad330:near
public CEventDraggedOutCar__dtor
public loc_4ad36b
public loc_4ad37b
.text segment byte public use32 'CODE'
CEventDraggedOutCar__dtor:
push -1
push offset _eh_handler_4ad330
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CEventDraggedOutCar
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
lea eax, [esi + 018h]
mov dword ptr [esp + 010h], 0
je short loc_4ad36b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4ad36b:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
je short loc_4ad37b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4ad37b:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
