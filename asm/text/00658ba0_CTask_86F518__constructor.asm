.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86F518:byte
extern _eh_handler_658ba0:near
public CTask_86F518__constructor
public loc_658bff
public loc_658c0b
.text segment byte public use32 'CODE'
CTask_86F518__constructor:
push -1
push offset _eh_handler_658ba0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
lea edi, [esi + 010h]
mov dword ptr [edi], edx
mov dl, byte ptr [esp + 024h]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], 0
mov dword ptr [esi], offset __vt__CTask_86F518
mov dword ptr [eax], ecx
mov byte ptr [esi + 014h], dl
mov dword ptr [esi + 018h], 0
mov byte ptr [esi + 028h], 0
je short loc_658bff
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_658bff:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_658c0b
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_658c0b:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
.text ends
end
