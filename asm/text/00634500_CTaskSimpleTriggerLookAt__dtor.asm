.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskSimpleTriggerLookAt:byte
extern _eh_handler_634500:near
public CTaskSimpleTriggerLookAt__dtor
public loc_63453b
.text segment byte public use32 'CODE'
CTaskSimpleTriggerLookAt__dtor:
push -1
push offset _eh_handler_634500
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleTriggerLookAt
mov ecx, dword ptr [esi + 8]
test ecx, ecx
lea eax, [esi + 8]
mov dword ptr [esp + 010h], 0
je short loc_63453b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63453b:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
