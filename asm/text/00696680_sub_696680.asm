.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFollowLeaderInFormation__ctor:near
extern CTask_870CF0__constructor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN5CTasknwEj:near
extern _eh_handler_696680:near
extern unk_870c1c:byte
extern unk_870d1c:byte
public sub_696680
public loc_69670d
public loc_69674f
public loc_696796
public loc_6967a6
public loc_6967bb
public loc_6967ee
public loc_6967f0
public loc_69680d
.text segment byte public use32 'CODE'
sub_696680:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_696680
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0391h
push edi
jg near ptr loc_696796
je near ptr loc_69674f
cmp ecx, 0CBh
je short loc_69670d
cmp ecx, 02CFh
jne near ptr loc_69680d
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_6967a6
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx + 058Ch]
push 07D0h
push edx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_69670d:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_6967a6
push 041000000h
push 0
push 0
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_69674f:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je short loc_6967a6
mov ecx, dword ptr ds:[unk_870c1c]
push ecx
mov ecx, dword ptr [esi + 010h]
lea edx, [esi + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexFollowLeaderInFormation__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_696796:
cmp ecx, 039Ah
je short loc_6967bb
cmp ecx, 0516h
jne short loc_69680d
loc_6967a6:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6967bb:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6967ee
mov ecx, dword ptr ds:[unk_870d1c]
mov edx, dword ptr [esi + 010h]
push ecx
push 03E8h
push edx
mov ecx, eax
call near ptr CTask_870CF0__constructor
jmp short loc_6967f0
loc_6967ee:
xor eax, eax
loc_6967f0:
add esi, 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
lea edi, [eax + 028h]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
mov dword ptr [eax + 050h], 7
loc_69680d:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
.text ends
end
