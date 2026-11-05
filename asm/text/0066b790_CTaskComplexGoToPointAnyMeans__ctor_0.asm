.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexGoToPointAnyMeans:byte
extern _eh_handler_66b790:near
public CTaskComplexGoToPointAnyMeans__ctor_0
public loc_66b80d
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAnyMeans__ctor_0:
push -1
push offset _eh_handler_66b790
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi], offset __vt__CTaskComplexGoToPointAnyMeans
mov edi, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 020h], ecx
mov ecx, dword ptr [esp + 02Ch]
xor edx, edx
lea eax, [esi + 020h]
mov dword ptr [esi + 024h], ecx
mov dword ptr [esi + 028h], edx
mov dword ptr [esi + 02Ch], edx
mov byte ptr [esi + 030h], dl
mov byte ptr [esi + 031h], dl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 014h], edx
je short loc_66b80d
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_66b80d:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
