.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_8706F8:byte
extern _eh_handler_683340:near
public CTask_8706F8__constructor
.text segment byte public use32 'CODE'
CTask_8706F8__constructor:
push -1
push offset _eh_handler_683340
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_8706F8
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 024h], al
mov byte ptr [esi + 025h], al
mov dword ptr [esi + 010h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 010h], eax
lea eax, [esi + 0Ch]
mov dword ptr [esi + 014h], edx
mov dl, byte ptr [esp + 024h]
push eax
mov dword ptr [eax], ecx
mov byte ptr [esi + 018h], dl
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
