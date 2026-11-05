.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV15CEventAreaCodes:byte
extern _eh_handler_4b2190:near
public _ZN15CEventAreaCodesC2EP4CPed
public loc_4b21d2
.text segment byte public use32 'CODE'
_ZN15CEventAreaCodesC2EP4CPed:
push -1
push offset _eh_handler_4b2190
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor edx, edx
mov dword ptr [esp + 4], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov ecx, dword ptr [esp + 018h]
cmp ecx, edx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset _ZTV15CEventAreaCodes
mov dword ptr [eax], ecx
je short loc_4b21d2
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b21d2:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
