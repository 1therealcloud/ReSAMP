.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleWaitUntilPedIsOutCar:byte
extern _eh_handler_649450:near
public CTaskSimpleWaitUntilPedIsOutCar__ctor
public loc_6494b0
.text segment byte public use32 'CODE'
CTaskSimpleWaitUntilPedIsOutCar__ctor:
push -1
push offset _eh_handler_649450
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
mov edi, dword ptr [esp + 024h]
mov dword ptr [esi], offset __vt__CTaskSimpleWaitUntilPedIsOutCar
lea eax, [esi + 8]
mov dword ptr [eax], ecx
mov byte ptr [esi + 0Ch], 1
mov ebx, dword ptr [edi]
lea edx, [esi + 010h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ebx
mov edi, dword ptr [edi + 8]
mov dword ptr [esp + 018h], 0
mov dword ptr [edx + 8], edi
je short loc_6494b0
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6494b0:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
