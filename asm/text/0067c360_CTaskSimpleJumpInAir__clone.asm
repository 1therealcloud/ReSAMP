.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleInAirC2Ebbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_67c360:near
public CTaskSimpleJumpInAir__clone
public loc_67c3cf
.text segment byte public use32 'CODE'
CTaskSimpleJumpInAir__clone:
push -1
push offset _eh_handler_67c360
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
je short loc_67c3cf
mov dl, byte ptr [esi + 024h]
xor ecx, ecx
mov cl, dl
shr cl, 2
and ecx, 0FFFFFF01h
push ecx
xor ecx, ecx
mov cl, dl
shr cl, 1
and edx, 0FFFFFF01h
and ecx, 0FFFFFF01h
push ecx
push edx
mov ecx, eax
call near ptr _ZN16CTaskSimpleInAirC2Ebbb
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_67c3cf:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
