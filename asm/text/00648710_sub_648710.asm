.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGetUpAndStandStill__ctor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN31CTaskComplexCarSlowBeDraggedOutC2EP8CVehicleib:near
extern _ZN5CTasknwEj:near
extern _eh_handler_648710:near
public sub_648710
public loc_648788
public loc_6487b5
public loc_6487de
public loc_6487ee
public loc_648812
public loc_648845
public loc_648889
public loc_648899
public loc_64889b
public loc_6488ad
.text segment byte public use32 'CODE'
sub_648710:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_648710
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0330h
jg near ptr loc_648889
je near ptr loc_648845
cmp ecx, 0CEh
je near ptr loc_648812
cmp ecx, 02C0h
jne near ptr loc_64889b
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [edx + 0DEh]
add ecx, 058h
cmp ecx, 067h
jne short loc_648788
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 0Ch], 2
jmp short loc_6487de
loc_648788:
cmp ecx, 070h
jne short loc_6487b5
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je near ptr loc_648899
push 1
push 0
push 0
push 0Ah
jmp short loc_6487ee
loc_6487b5:
cmp dword ptr [esi + 010h], 8
jne near ptr loc_64889b
cmp ecx, 068h
jne near ptr loc_64889b
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 0Ch], 4
loc_6487de:
test eax, eax
je near ptr loc_648899
push 1
push 0
push 0
push 8
loc_6487ee:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_648812:
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_648899
mov ecx, eax
call near ptr CTaskComplexGetUpAndStandStill__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_648845:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 5
je short loc_648899
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esp + 018h]
push 1
push ecx
mov ecx, dword ptr [edx + 058Ch]
push ecx
mov ecx, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_648889:
cmp ecx, 0337h
je short loc_6488ad
cmp ecx, 0516h
jne short loc_64889b
loc_648899:
xor eax, eax
loc_64889b:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6488ad:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_648899
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push 0
push edx
push ecx
mov ecx, eax
call near ptr _ZN31CTaskComplexCarSlowBeDraggedOutC2EP8CVehicleib
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
