.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedCollisionWithPed__ctor:near
extern __vt__CEventPlayerCollisionWithPed:byte
public CEventPlayerCollisionWithPed__ctor
.text segment byte public use32 'CODE'
CEventPlayerCollisionWithPed__ctor:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
push esi
push eax
mov eax, dword ptr [esp + 018h]
mov esi, ecx
mov ecx, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 018h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr CEventPedCollisionWithPed__ctor
mov dword ptr [esi], offset __vt__CEventPlayerCollisionWithPed
mov eax, esi
pop esi
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
