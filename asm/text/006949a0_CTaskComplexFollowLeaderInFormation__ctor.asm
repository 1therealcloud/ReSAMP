.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexFollowLeaderInFormation:byte
extern _eh_handler_6949a0:near
public CTaskComplexFollowLeaderInFormation__ctor
public loc_694a11
.text segment byte public use32 'CODE'
CTaskComplexFollowLeaderInFormation__ctor:
push -1
push offset _eh_handler_6949a0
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
mov ecx, dword ptr [esp + 024h]
test ecx, ecx
mov edi, dword ptr [esp + 028h]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTaskComplexFollowLeaderInFormation
lea eax, [esi + 010h]
mov dword ptr [eax], ecx
mov ebx, dword ptr [edi]
lea edx, [esi + 014h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ebx
mov edi, dword ptr [edi + 8]
mov dword ptr [edx + 8], edi
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], 0
mov dword ptr [esi + 020h], 4
mov dword ptr [esi + 024h], edx
je short loc_694a11
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_694a11:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
