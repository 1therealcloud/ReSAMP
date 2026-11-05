.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV26CTaskSimpleThrowProjectile:byte
extern _eh_handler_61f8b0:near
public _ZN26CTaskSimpleThrowProjectileC2EP7CEntity7CVector
public loc_61f903
public loc_61f91c
.text segment byte public use32 'CODE'
_ZN26CTaskSimpleThrowProjectileC2EP7CEntity7CVector:
push -1
push offset _eh_handler_61f8b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 01Ch]
xor ebx, ebx
lea eax, [esi + 0Ch]
mov dword ptr [eax], ecx
mov dword ptr [esi], offset _ZTV26CTaskSimpleThrowProjectile
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov ecx, dword ptr [eax]
cmp ecx, ebx
mov dword ptr [esp + 014h], ebx
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
je short loc_61f903
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61f903:
mov eax, dword ptr [esp + 020h]
cmp eax, ebx
je short loc_61f91c
mov edx, dword ptr [eax]
mov dword ptr [esi + 010h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 014h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esi + 018h], edx
loc_61f91c:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
