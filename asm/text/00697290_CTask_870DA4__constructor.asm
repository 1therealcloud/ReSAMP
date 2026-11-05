.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_870DA4:byte
extern _eh_handler_697290:near
public CTask_870DA4__constructor
public loc_6972f3
public loc_6972ff
.text segment byte public use32 'CODE'
CTask_870DA4__constructor:
push -1
push offset _eh_handler_697290
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 0Ch], eax
xor ebx, ebx
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi], offset __vt__CTask_870DA4
lea eax, [esi + 010h]
mov dword ptr [esi + 014h], edx
lea edi, [esi + 014h]
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
mov byte ptr [esi + 020h], bl
mov byte ptr [esi + 021h], bl
mov ecx, dword ptr [eax]
cmp ecx, ebx
mov dword ptr [esp + 018h], ebx
je short loc_6972f3
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6972f3:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_6972ff
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6972ff:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
