.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV6CEvent:byte
extern _eh_handler_4afe70:near
extern _vmt_CEvent_85B2E0:byte
public _CEvent_85B2E0__destructor
public loc_4afeab
public loc_4afebb
.text segment byte public use32 'CODE'
_CEvent_85B2E0__destructor:
push -1
push offset _eh_handler_4afe70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _vmt_CEvent_85B2E0
mov ecx, dword ptr [esi + 038h]
test ecx, ecx
lea eax, [esi + 038h]
mov dword ptr [esp + 010h], 0
je short loc_4afeab
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4afeab:
mov ecx, dword ptr [esi + 030h]
test ecx, ecx
lea eax, [esi + 030h]
je short loc_4afebb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4afebb:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
