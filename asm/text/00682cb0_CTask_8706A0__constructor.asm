.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_8706A0:byte
extern _eh_handler_682cb0:near
public CTask_8706A0__constructor
public loc_682d0a
.text segment byte public use32 'CODE'
CTask_8706A0__constructor:
push -1
push offset _eh_handler_682cb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov al, byte ptr [esp + 018h]
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi + 014h], edx
mov dx, word ptr [esp + 024h]
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTask_8706A0
mov dword ptr [eax], ecx
mov word ptr [esi + 018h], dx
je short loc_682d0a
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_682d0a:
mov ecx, dword ptr [esp + 8]
mov byte ptr [esi + 01Ah], 0
mov dword ptr [esi + 01Ch], 0
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
