.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CEventD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_65dc10:near
extern _vmt_CEvent_86F878:byte
public _CEvent_86F878__destructor
public loc_65dc4b
.text segment byte public use32 'CODE'
_CEvent_86F878__destructor:
push -1
push offset _eh_handler_65dc10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _vmt_CEvent_86F878
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_65dc4b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_65dc4b:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN6CEventD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
