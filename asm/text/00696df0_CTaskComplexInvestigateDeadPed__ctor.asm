.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexInvestigateDeadPed:byte
extern _eh_handler_696df0:near
public CTaskComplexInvestigateDeadPed__ctor
public loc_696e58
.text segment byte public use32 'CODE'
CTaskComplexInvestigateDeadPed__ctor:
push -1
push offset _eh_handler_696df0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
xor eax, eax
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi], offset __vt__CTaskComplexInvestigateDeadPed
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 018h], al
mov byte ptr [esi + 019h], al
lea edx, [esi + 0Ch]
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov ecx, dword ptr [edx]
cmp ecx, eax
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 038h], eax
je short loc_696e58
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_696e58:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h
.text ends
end
