.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveFollowPointRoute__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_673be0:near
public CTaskComplexMoveFollowPointRoute__clone
public loc_673c63
.text segment byte public use32 'CODE'
CTaskComplexMoveFollowPointRoute__clone:
push -1
push offset _eh_handler_673be0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 03Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_673c63
mov edx, dword ptr [esi + 028h]
mov ecx, edx
shr ecx, 2
shr edx, 3
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 01Ch]
and edx, 0FFFFFF01h
push edx
xor edx, edx
mov dl, byte ptr [esi + 028h]
and edx, 0FFFFFF01h
push edx
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexMoveFollowPointRoute__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_673c63:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
