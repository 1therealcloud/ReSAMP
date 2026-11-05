.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_69caf0:near
extern _vmt_CTaskAllocator_870EA8:byte
public _CTaskAllocator_870EA8__constructor
public loc_69cb3b
.text segment byte public use32 'CODE'
_CTaskAllocator_870EA8__constructor:
push -1
push offset _eh_handler_69caf0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov ecx, dword ptr [esp + 018h]
xor edx, edx
mov dword ptr [esi + 4], ecx
mov dword ptr [esi], offset _vmt_CTaskAllocator_870EA8
lea eax, [esi + 4]
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], dl
mov byte ptr [esi + 011h], dl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_69cb3b
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_69cb3b:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h
.text ends
end
