.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleTriggerLookAt:byte
extern _eh_handler_634440:near
public CTaskSimpleTriggerLookAt__ctor
public loc_6344ca
public loc_6344cd
.text segment byte public use32 'CODE'
CTaskSimpleTriggerLookAt__ctor:
push -1
push offset _eh_handler_634440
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
mov edi, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + 0Ch], edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [esi + 010h], edi
lea edi, [esi + 014h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 030h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 034h]
mov dword ptr [edi + 8], ebx
mov bl, byte ptr [esp + 038h]
mov edi, dword ptr [esp + 03Ch]
xor edx, edx
cmp ecx, edx
mov byte ptr [esi + 020h], bl
mov bl, byte ptr [esp + 044h]
mov dword ptr [esi + 024h], edi
mov edi, dword ptr [esp + 040h]
lea eax, [esi + 8]
mov dword ptr [esp + 018h], edx
mov dword ptr [esi], offset __vt__CTaskSimpleTriggerLookAt
mov dword ptr [eax], ecx
mov dword ptr [esi + 028h], edi
mov byte ptr [esi + 02Dh], bl
je short loc_6344ca
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov byte ptr [esi + 02Ch], 1
jmp short loc_6344cd
loc_6344ca:
mov byte ptr [esi + 02Ch], dl
loc_6344cd:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 028h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
