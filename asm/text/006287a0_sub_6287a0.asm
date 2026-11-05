.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDestroyCarArmed__ctor:near
extern CTask_86D994__constructor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6287a0:near
public sub_6287a0
public loc_62881a
public loc_628860
public loc_6288a3
.text segment byte public use32 'CODE'
sub_6287a0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6287a0
push eax
mov eax, dword ptr [esp + 010h]
cmp eax, 03EDh
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
jg near ptr loc_6288a3
je near ptr loc_628860
cmp eax, 02C0h
je short loc_62881a
cmp eax, 03ECh
jne near ptr loc_6288a3
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_6288a3
mov ecx, dword ptr [esi + 010h]
push ecx
mov ecx, eax
call near ptr CTask_86D994__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_62881a:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_6288a3
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [edx + 058Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_628860:
push 064h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_6288a3
mov edx, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexDestroyCarArmed__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6288a3:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
