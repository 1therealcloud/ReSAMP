.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86FA8C:byte
extern _eh_handler_660a30:near
public CTask_HandGesture__constructor
public loc_660a7f
.text segment byte public use32 'CODE'
CTask_HandGesture__constructor:
push -1
push offset _eh_handler_660a30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov bl, byte ptr [esp + 024h]
xor edx, edx
cmp ecx, edx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CTask_86FA8C
mov dword ptr [eax], ecx
mov dword ptr [esi + 010h], edx
mov byte ptr [esi + 014h], bl
mov byte ptr [esi + 015h], dl
je short loc_660a7f
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_660a7f:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
