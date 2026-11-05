.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86EF0C__constructor:near
extern CTask_86EFD0__constructor:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei:near
extern _ZN5CTasknwEj:near
extern _eh_handler_64c6a0:near
public sub_64c6a0
public loc_64c72a
public loc_64c76e
public loc_64c7a9
public loc_64c7b9
public loc_64c7bb
public loc_64c7cd
.text segment byte public use32 'CODE'
sub_64c6a0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_64c6a0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0336h
jg near ptr loc_64c7a9
je near ptr loc_64c76e
sub ecx, 0330h
je short loc_64c72a
sub ecx, 5
jne near ptr loc_64c7bb
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_64c7b9
mov edx, dword ptr [esi + 018h]
xor ecx, ecx
mov cl, byte ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86EF0C__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_64c72a:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je short loc_64c7b9
mov cl, byte ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
test cl, cl
sete cl
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_64c76e:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_64c7b9
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN34CTaskSimpleCarSetPedSlowDraggedOutC2EP8CVehiclei
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_64c7a9:
cmp ecx, 0342h
je short loc_64c7cd
cmp ecx, 0516h
jne short loc_64c7bb
loc_64c7b9:
xor eax, eax
loc_64c7bb:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_64c7cd:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_64c7b9
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86EFD0__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
