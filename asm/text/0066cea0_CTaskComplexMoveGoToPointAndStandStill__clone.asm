.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66cea0:near
public CTaskComplexMoveGoToPointAndStandStill__clone
public loc_66cf13
.text segment byte public use32 'CODE'
CTaskComplexMoveGoToPointAndStandStill__clone:
push -1
push offset _eh_handler_66cea0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 028h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66cf13
xor edx, edx
mov dl, byte ptr [esi + 024h]
xor ecx, ecx
mov cl, dl
shr cl, 1
and edx, 0FFFFFF01h
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 020h]
push edx
push ecx
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66cf13:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
