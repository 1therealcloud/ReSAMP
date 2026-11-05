.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F018__constructor:near
extern CTask_86F044__constructor:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63b6c0:near
public sub_63b6c0
public loc_63b73c
public loc_63b775
public loc_63b7ac
public loc_63b7b4
public loc_63b7b6
.text segment byte public use32 'CODE'
sub_63b6c0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63b6c0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 033Fh
jg near ptr loc_63b7ac
je near ptr loc_63b775
sub ecx, 032Ch
je short loc_63b73c
sub ecx, 012h
jne near ptr loc_63b7b6
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_63b7b4
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTask_86F018__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63b73c:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_63b7b4
mov edx, dword ptr [esi + 0Ch]
push 0
push edx
mov ecx, eax
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63b775:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_63b7b4
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTask_86F044__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63b7ac:
cmp ecx, 0516h
jne short loc_63b7b6
loc_63b7b4:
xor eax, eax
loc_63b7b6:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
