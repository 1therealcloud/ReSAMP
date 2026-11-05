.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexReactToGunAimedAt:byte
extern _eh_handler_6971b0:near
public CTaskComplexReactToGunAimedAt__ctor
public loc_697200
.text segment byte public use32 'CODE'
CTaskComplexReactToGunAimedAt__ctor:
push -1
push offset _eh_handler_6971b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
xor edx, edx
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi], offset __vt__CTaskComplexReactToGunAimedAt
lea eax, [esi + 0Ch]
mov dword ptr [esi + 010h], edx
mov dword ptr [esi + 014h], edx
mov byte ptr [esi + 018h], dl
mov byte ptr [esi + 019h], dl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_697200
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_697200:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
