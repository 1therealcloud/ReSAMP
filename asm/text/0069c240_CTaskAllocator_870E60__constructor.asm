.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_69c240:near
extern _vmt_CTaskAllocator_870E60:byte
public _CTaskAllocator_870E60__constructor
public loc_69c29e
public loc_69c2aa
.text segment byte public use32 'CODE'
_CTaskAllocator_870E60__constructor:
push -1
push offset _eh_handler_69c240
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [esp + 028h]
xor ebx, ebx
lea eax, [esi + 4]
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi], offset _vmt_CTaskAllocator_870E60
mov dword ptr [esi + 8], edx
lea edi, [esi + 0Ch]
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], bl
mov ecx, dword ptr [eax]
cmp ecx, ebx
mov dword ptr [esp + 018h], ebx
je short loc_69c29e
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_69c29e:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_69c2aa
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_69c2aa:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
.text ends
end
