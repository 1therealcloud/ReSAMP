.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexDriveFireTruck:byte
extern _eh_handler_659310:near
public CTaskComplexDriveFireTruck__ctor
public loc_65936b
public loc_659377
.text segment byte public use32 'CODE'
CTaskComplexDriveFireTruck__ctor:
push -1
push offset _eh_handler_659310
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov dl, byte ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
mov byte ptr [esi + 010h], dl
mov edx, dword ptr [esp + 020h]
lea eax, [esi + 0Ch]
lea edi, [esi + 014h]
mov dword ptr [esp + 014h], 0
mov dword ptr [esi], offset __vt__CTaskComplexDriveFireTruck
mov dword ptr [eax], ecx
mov dword ptr [edi], edx
mov dword ptr [esi + 018h], 0
je short loc_65936b
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65936b:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_659377
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_659377:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
