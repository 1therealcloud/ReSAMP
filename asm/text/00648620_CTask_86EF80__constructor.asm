.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86EF80:byte
extern _eh_handler_648620:near
public CTask_86EF80__constructor
public loc_64866a
.text segment byte public use32 'CODE'
CTask_86EF80__constructor:
push -1
push offset _eh_handler_648620
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov edx, dword ptr [esp + 01Ch]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTask_86EF80
mov dword ptr [eax], ecx
mov dword ptr [esi + 010h], edx
je short loc_64866a
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_64866a:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
