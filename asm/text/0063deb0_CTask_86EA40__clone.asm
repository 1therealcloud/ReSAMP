.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CTaskComplexShuffleSeatsC2EP8CVehicle:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63deb0:near
public CTask_86EA40__clone
public loc_63defe
.text segment byte public use32 'CODE'
CTask_86EA40__clone:
push -1
push offset _eh_handler_63deb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 02Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63defe
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN24CTaskComplexShuffleSeatsC2EP8CVehicle
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63defe:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
