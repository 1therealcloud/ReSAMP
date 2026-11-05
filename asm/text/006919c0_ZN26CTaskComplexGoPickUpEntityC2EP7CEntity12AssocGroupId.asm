.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV26CTaskComplexGoPickUpEntity:byte
extern _eh_handler_6919c0:near
public _ZN26CTaskComplexGoPickUpEntityC2EP7CEntity12AssocGroupId
public loc_691a23
.text segment byte public use32 'CODE'
_ZN26CTaskComplexGoPickUpEntityC2EP7CEntity12AssocGroupId:
push -1
push offset _eh_handler_6919c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 0Ch], ecx
xor ebx, ebx
mov dword ptr [esi], offset _ZTV26CTaskComplexGoPickUpEntity
lea eax, [esi + 0Ch]
mov ecx, 0C479C000h
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 024h], ebx
mov ecx, dword ptr [eax]
cmp ecx, ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esi + 02Ch], edx
je short loc_691a23
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_691a23:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 028h], ebx
mov byte ptr [esi + 030h], bl
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
