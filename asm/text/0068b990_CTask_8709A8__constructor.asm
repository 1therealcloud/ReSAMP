.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexArrestPed:byte
extern _eh_handler_68b990:near
public CTask_8709A8__constructor
public loc_68b9d4
.text segment byte public use32 'CODE'
CTask_8709A8__constructor:
push -1
push offset _eh_handler_68b990
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
xor edx, edx
cmp ecx, edx
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset __vt__CTaskComplexArrestPed
mov dword ptr [eax], ecx
mov dword ptr [esi + 020h], edx
je short loc_68b9d4
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_68b9d4:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
