.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CEventC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_65dc70:near
extern _vmt_CEvent_86F8B8:byte
public _CEvent_86F8B8__constructor
public loc_65dcce
.text segment byte public use32 'CODE'
_CEvent_86F8B8__constructor:
push -1
push offset _eh_handler_65dc70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN6CEventC2Ev
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _vmt_CEvent_86F8B8
mov dword ptr [eax], ecx
je short loc_65dcce
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov al, byte ptr [esp + 01Ch]
mov byte ptr [esi + 010h], al
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
loc_65dcce:
mov cl, byte ptr [esp + 01Ch]
mov byte ptr [esi + 010h], cl
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
