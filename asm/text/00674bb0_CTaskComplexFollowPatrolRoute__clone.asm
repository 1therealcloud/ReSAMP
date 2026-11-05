.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN29CTaskComplexFollowPatrolRouteC2EiRK12CPatrolRouteiff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_674bb0:near
public CTaskComplexFollowPatrolRoute__clone
public loc_674c10
.text segment byte public use32 'CODE'
CTaskComplexFollowPatrolRoute__clone:
push -1
push offset _eh_handler_674bb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 030h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_674c10
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
push ecx
movsx ecx, word ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esi + 01Ch]
push ecx
movsx ecx, word ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN29CTaskComplexFollowPatrolRouteC2EiRK12CPatrolRouteiff
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_674c10:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
