.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86EB6C:byte
extern _eh_handler_640430:near
public CTask_86EB6C__constructor
public loc_640498
.text segment byte public use32 'CODE'
CTask_86EB6C__constructor:
push -1
push offset _eh_handler_640430
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 0
push 1
push 0
push 0
mov esi, ecx
push 0
mov dword ptr [esp + 018h], esi
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
lea eax, [esi + 050h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTask_86EB6C
mov dword ptr [eax], ecx
je short loc_640498
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 020h], eax
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
loc_640498:
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 020h], ecx
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
