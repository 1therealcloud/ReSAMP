.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexWalkRoundCarWhileWandering__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_655b00:near
public CTaskComplexWalkRoundCarWhileWandering__clone
public loc_655b70
.text segment byte public use32 'CODE'
CTaskComplexWalkRoundCarWhileWandering__clone:
push -1
push offset _eh_handler_655b00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 058h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_655b70
mov cl, byte ptr [esi + 0Eh]
shl cl, 4
movsx edx, cl
xor ecx, ecx
mov cl, byte ptr [esi + 0Dh]
sar edx, 4
push edx
mov edx, dword ptr [esi + 01Ch]
and ecx, 0FFFFFF01h
push ecx
push edx
movsx edx, byte ptr [esi + 0Ch]
lea ecx, [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexWalkRoundCarWhileWandering__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_655b70:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
