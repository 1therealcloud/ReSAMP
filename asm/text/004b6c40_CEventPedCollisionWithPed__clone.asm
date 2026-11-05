.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedCollisionWithPed__ctor:near
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _eh_handler_4b6c40:near
public CEventPedCollisionWithPed__clone
public loc_4b6cac
.text segment byte public use32 'CODE'
CEventPedCollisionWithPed__clone:
push -1
push offset _eh_handler_4b6c40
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
je short loc_4b6cac
movsx ecx, word ptr [esi + 032h]
movsx edx, word ptr [esi + 030h]
push ecx
push edx
lea ecx, [esi + 024h]
push ecx
mov ecx, dword ptr [esi + 014h]
lea edx, [esi + 018h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CEventPedCollisionWithPed__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4b6cac:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
