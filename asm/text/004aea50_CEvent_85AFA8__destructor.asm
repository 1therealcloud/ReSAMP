.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV6CEvent:byte
extern _eh_handler_4aea50:near
extern _vmt_CEvent_85AFA8:byte
public _CEvent_85AFA8__destructor
public loc_4aea8b
public loc_4aea9b
.text segment byte public use32 'CODE'
_CEvent_85AFA8__destructor:
push -1
push offset _eh_handler_4aea50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _vmt_CEvent_85AFA8
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], 0
je short loc_4aea8b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4aea8b:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
je short loc_4aea9b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4aea9b:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
