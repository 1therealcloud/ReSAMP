.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexSeekEntityAiming:byte
extern _eh_handler_694b90:near
public CTaskComplexSeekEntityAiming__ctor
public loc_694be1
.text segment byte public use32 'CODE'
CTaskComplexSeekEntityAiming__ctor:
push -1
push offset _eh_handler_694b90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov dword ptr [esi + 010h], edx
mov edx, dword ptr [esp + 020h]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTaskComplexSeekEntityAiming
mov dword ptr [eax], ecx
mov dword ptr [esi + 014h], edx
je short loc_694be1
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_694be1:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
