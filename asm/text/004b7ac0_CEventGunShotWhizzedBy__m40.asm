.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGunShotWhizzedBy__ctor:near
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _eh_handler_4b7ac0:near
public CEventGunShotWhizzedBy__m40
public loc_4b7b1d
.text segment byte public use32 'CODE'
CEventGunShotWhizzedBy__m40:
push -1
push offset _eh_handler_4b7ac0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4b7b1d
xor ecx, ecx
mov cl, byte ptr [esi + 030h]
lea edx, [esi + 024h]
push ecx
push edx
mov edx, dword ptr [esi + 014h]
lea ecx, [esi + 018h]
push ecx
push edx
mov ecx, eax
call near ptr CEventGunShotWhizzedBy__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4b7b1d:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
