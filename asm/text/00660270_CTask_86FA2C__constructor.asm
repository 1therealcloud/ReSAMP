.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20IsEntityPointerValidP7CEntity:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86FA2C:byte
extern _eh_handler_660270:near
public CTask_86FA2C__constructor
public loc_6602d3
public loc_6602d6
.text segment byte public use32 'CODE'
CTask_86FA2C__constructor:
push -1
push offset _eh_handler_660270
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 024h]
xor ebx, ebx
mov dword ptr [esi], offset __vt__CTask_86FA2C
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
mov byte ptr [esi + 020h], bl
mov byte ptr [esi + 021h], bl
push edi
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esi + 0Ch], eax
call near ptr _Z20IsEntityPointerValidP7CEntity
add esp, 4
test al, al
je short loc_6602d3
lea eax, [esi + 010h]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
jmp short loc_6602d6
loc_6602d3:
mov dword ptr [esi + 010h], ebx
loc_6602d6:
mov ecx, dword ptr [esp + 028h]
mov byte ptr [esi + 024h], bl
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [esp + 010h]
mov byte ptr [esi + 025h], bl
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
