.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CEventLeaderEnteredCarAsDriver:byte
extern _eh_handler_48e220:near
public CEventLeaderEnteredCarAsDriver__dtor
public loc_48e25b
.text segment byte public use32 'CODE'
CEventLeaderEnteredCarAsDriver__dtor:
push -1
push offset _eh_handler_48e220
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CEventLeaderEnteredCarAsDriver
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
je short loc_48e25b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_48e25b:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN22CEventEditableResponseD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
