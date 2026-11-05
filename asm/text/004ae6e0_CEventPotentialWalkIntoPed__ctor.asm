.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventPotentialWalkIntoPed:byte
extern _eh_handler_4ae6e0:near
public CEventPotentialWalkIntoPed__ctor
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoPed__ctor:
push -1
push offset _eh_handler_4ae6e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor eax, eax
mov dword ptr [esp + 4], esi
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 8], al
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esi], offset __vt__CEventPotentialWalkIntoPed
mov edx, dword ptr [ecx]
lea eax, [esi + 014h]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 018h]
lea eax, [esi + 020h]
push eax
mov dword ptr [eax], ecx
mov dword ptr [esi + 024h], edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
.text ends
end
