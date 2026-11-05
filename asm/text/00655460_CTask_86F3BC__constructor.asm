.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86F3BC:byte
extern _eh_handler_655460:near
public CTask_86F3BC__constructor
public loc_6554ba
.text segment byte public use32 'CODE'
CTask_86F3BC__constructor:
push -1
push offset _eh_handler_655460
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi], offset __vt__CTask_86F3BC
mov edx, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
lea eax, [esi + 018h]
mov dword ptr [esp + 010h], 0
mov dword ptr [eax], ecx
je short loc_6554ba
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6554ba:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
