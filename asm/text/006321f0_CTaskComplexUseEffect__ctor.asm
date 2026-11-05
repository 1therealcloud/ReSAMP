.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexUseEffect:byte
extern _eh_handler_6321f0:near
public CTaskComplexUseEffect__ctor
public loc_632248
.text segment byte public use32 'CODE'
CTaskComplexUseEffect__ctor:
push -1
push offset _eh_handler_6321f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi + 0Ch], eax
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset __vt__CTaskComplexUseEffect
mov dword ptr [eax], ecx
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], edx
mov dword ptr [esi + 01Ch], 4
mov byte ptr [esi + 020h], dl
je short loc_632248
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_632248:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h
.text ends
end
