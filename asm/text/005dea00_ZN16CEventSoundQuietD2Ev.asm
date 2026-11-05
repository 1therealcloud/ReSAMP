.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV16CEventSoundQuiet:byte
extern _eh_handler_5dea00:near
public _ZN16CEventSoundQuietD2Ev
public loc_5dea3b
.text segment byte public use32 'CODE'
_ZN16CEventSoundQuietD2Ev:
push -1
push offset _eh_handler_5dea00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV16CEventSoundQuiet
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
je short loc_5dea3b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5dea3b:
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
