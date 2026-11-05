.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV22CTaskSimpleEvasiveDive:byte
extern _eh_handler_653560:near
public CTaskSimpleEvasiveDive__CTaskSimpleEvasiveDive
public loc_6535a7
.text segment byte public use32 'CODE'
CTaskSimpleEvasiveDive__CTaskSimpleEvasiveDive:
push -1
push offset _eh_handler_653560
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 018h]
xor edx, edx
cmp ecx, edx
lea eax, [esi + 8]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset _ZTV22CTaskSimpleEvasiveDive
mov dword ptr [eax], ecx
mov byte ptr [esi + 0Ch], dl
mov dword ptr [esi + 010h], edx
je short loc_6535a7
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6535a7:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
