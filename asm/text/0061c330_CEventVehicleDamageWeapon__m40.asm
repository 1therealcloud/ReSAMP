.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamage__ctor:near
extern _ZN6CEventnwEj:near
extern __vt__CEventVehicleDamageWeapon:byte
extern _eh_handler_61c330:near
public CEventVehicleDamageWeapon__m40
public loc_61c37f
.text segment byte public use32 'CODE'
CEventVehicleDamageWeapon__m40:
push -1
push offset _eh_handler_61c330
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_61c37f
mov eax, dword ptr [edi + 01Ch]
mov ecx, dword ptr [edi + 018h]
mov edx, dword ptr [edi + 014h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr CEventVehicleDamage__ctor
mov dword ptr [esi], offset __vt__CEventVehicleDamageWeapon
mov eax, esi
loc_61c37f:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
