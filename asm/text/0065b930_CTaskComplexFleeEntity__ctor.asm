.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexFleeEntity:byte
extern _eh_handler_65b930:near
public CTaskComplexFleeEntity__ctor
public loc_65b9a3
.text segment byte public use32 'CODE'
CTaskComplexFleeEntity__ctor:
push -1
push offset _eh_handler_65b930
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esp + 020h]
lea eax, [esi + 0Ch]
xor edx, edx
mov dword ptr [esi], offset __vt__CTaskComplexFleeEntity
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 024h], edx
mov byte ptr [esi + 028h], dl
mov byte ptr [esi + 029h], dl
mov dword ptr [esi + 02Ch], ecx
mov cl, byte ptr [esp + 01Ch]
mov byte ptr [esi + 030h], cl
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 034h], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 038h], ecx
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_65b9a3
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65b9a3:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
