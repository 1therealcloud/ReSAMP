.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexLeaveCarAndFlee:byte
extern _eh_handler_63bf90:near
public CTaskComplexLeaveCarAndFlee__ctor
public loc_63c001
.text segment byte public use32 'CODE'
CTaskComplexLeaveCarAndFlee__ctor:
push -1
push offset _eh_handler_63bf90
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
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
mov edx, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 024h]
mov dword ptr [esi + 010h], edx
mov dword ptr [esi], offset __vt__CTaskComplexLeaveCarAndFlee
lea eax, [esi + 0Ch]
mov dword ptr [eax], ecx
mov ebx, dword ptr [edi]
lea edx, [esi + 014h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ebx
mov edi, dword ptr [edi + 8]
mov dword ptr [edx + 8], edi
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 020h], edx
mov dl, byte ptr [esp + 030h]
mov dword ptr [esp + 018h], 0
mov byte ptr [esi + 024h], dl
je short loc_63c001
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63c001:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
