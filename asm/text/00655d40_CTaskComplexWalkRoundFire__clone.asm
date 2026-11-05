.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexWalkRoundFire__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_655d40:near
public CTaskComplexWalkRoundFire__clone
public loc_655d9a
.text segment byte public use32 'CODE'
CTaskComplexWalkRoundFire__clone:
push -1
push offset _eh_handler_655d40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 038h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_655d9a
mov edx, dword ptr [esi + 01Ch]
lea ecx, [esi + 020h]
push ecx
push edx
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexWalkRoundFire__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_655d9a:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
