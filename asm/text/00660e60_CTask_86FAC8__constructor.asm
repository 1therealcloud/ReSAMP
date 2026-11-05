.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86FAC8:byte
extern _eh_handler_660e60:near
public CTask_86FAC8__constructor
public loc_660eac
.text segment byte public use32 'CODE'
CTask_86FAC8__constructor:
push -1
push offset _eh_handler_660e60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 020h]
xor edx, edx
cmp ecx, edx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CTask_86FAC8
mov dword ptr [eax], ecx
mov dword ptr [esi + 010h], edi
mov byte ptr [esi + 014h], dl
je short loc_660eac
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_660eac:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
