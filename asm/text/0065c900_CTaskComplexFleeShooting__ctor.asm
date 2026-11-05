.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexFleeShooting:byte
extern _eh_handler_65c900:near
public CTaskComplexFleeShooting__ctor
public loc_65c977
.text segment byte public use32 'CODE'
CTaskComplexFleeShooting__ctor:
push -1
push offset _eh_handler_65c900
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 020h]
push esi
push eax
mov eax, dword ptr [esp + 024h]
mov esi, ecx
mov ecx, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
push ecx
push edx
mov ecx, esi
mov dword ptr [esp + 01Ch], esi
call near ptr CTaskComplexSmartFleeEntity__ctor
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 02Ch]
xor edx, edx
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], ecx
mov dword ptr [esi], offset __vt__CTaskComplexFleeShooting
lea eax, [esi + 0Ch]
mov dword ptr [esi + 048h], edx
mov dword ptr [esi + 04Ch], edx
mov byte ptr [esi + 050h], dl
mov byte ptr [esi + 051h], dl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_65c977
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65c977:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
db 090h,090h,090h,090h,090h
.text ends
end
