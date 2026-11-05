.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFollowLeaderAnyMeans__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6957b0:near
public CTaskComplexFollowLeaderAnyMeans__clone
public loc_695806
.text segment byte public use32 'CODE'
CTaskComplexFollowLeaderAnyMeans__clone:
push -1
push offset _eh_handler_6957b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 024h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_695806
mov edx, dword ptr [esi + 010h]
lea ecx, [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexFollowLeaderAnyMeans__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_695806:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
