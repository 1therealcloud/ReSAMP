.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedCollisionWithPed__ctor:near
extern _ZN6CEventnwEj:near
extern __vt__CEventPedCollisionWithPlayer:byte
extern _eh_handler_5feda0:near
public CEventPedCollisionWithPlayer__clone
public loc_5fee07
.text segment byte public use32 'CODE'
CEventPedCollisionWithPlayer__clone:
push -1
push offset _eh_handler_5feda0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 034h
mov esi, ecx
call near ptr _ZN6CEventnwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 8], edi
xor eax, eax
cmp edi, eax
mov dword ptr [esp + 014h], eax
je short loc_5fee07
movsx eax, word ptr [esi + 032h]
fld dword ptr [esi + 010h]
movsx ecx, word ptr [esi + 030h]
push eax
push ecx
mov ecx, dword ptr [esi + 014h]
lea edx, [esi + 024h]
push edx
xor edx, edx
mov dx, word ptr [esi + 0Ch]
lea eax, [esi + 018h]
push eax
push ecx
push ecx
mov ecx, edi
fstp dword ptr [esp]
push edx
call near ptr CEventPedCollisionWithPed__ctor
mov dword ptr [edi], offset __vt__CEventPedCollisionWithPlayer
mov eax, edi
loc_5fee07:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
