.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleSlideToCoord__ctor:near
extern _ZN23CTaskSimpleSlideToCoordC2ERK7CVectorffPKcS4_ifbi:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66d300:near
public CTaskSimpleSlideToCoord__clone
public loc_66d37f
public loc_66d3ba
.text segment byte public use32 'CODE'
CTaskSimpleSlideToCoord__clone:
push -1
push offset _eh_handler_66d300
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
test byte ptr [esi + 078h], 2
push 080h
je short loc_66d37f
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66d3ba
mov ecx, dword ptr [esi + 040h]
xor edx, edx
mov dl, byte ptr [esi + 0Ch]
and dl, 010h
push ecx
mov ecx, dword ptr [esi + 038h]
shr dl, 4
push edx
mov edx, dword ptr [esi + 05Ch]
push ecx
push edx
lea ecx, [esi + 028h]
push ecx
mov ecx, dword ptr [esi + 074h]
lea edx, [esi + 010h]
push edx
mov edx, dword ptr [esi + 070h]
push ecx
push edx
add esi, 064h
push esi
mov ecx, eax
call near ptr _ZN23CTaskSimpleSlideToCoordC2ERK7CVectorffPKcS4_ifbi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66d37f:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_66d3ba
mov ecx, dword ptr [esi + 074h]
mov edx, dword ptr [esi + 070h]
push ecx
push edx
add esi, 064h
push esi
mov ecx, eax
call near ptr CTaskSimpleSlideToCoord__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66d3ba:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
