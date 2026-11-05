.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDestroyCar__ctor:near
extern CTaskComplexMoveSeekEntity__ctor:near
extern CTaskSimpleShakeFist__ctor:near
extern CTask_86EAAC__constructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_629080:near
extern fOne:byte
extern unk_859e30:byte
extern unk_859e34:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
public sub_629080
public loc_62911d
public loc_629154
public loc_62919e
public loc_629237
public loc_629252
public loc_629297
public loc_6292ac
public loc_6292c0
public loc_62930d
public loc_629323
public loc_62934e
.text segment byte public use32 'CODE'
sub_629080:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_629080
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je near ptr loc_6292ac
mov eax, dword ptr [esp + 014h]
cmp eax, 0398h
jg near ptr loc_629297
je near ptr loc_629252
cmp eax, 02C0h
jg near ptr loc_62919e
je near ptr loc_629154
cmp eax, 012Eh
je short loc_62911d
cmp eax, 02BDh
jne near ptr loc_6292ac
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 8
je near ptr loc_6292ac
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_62911d:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je near ptr loc_6292ac
mov ecx, eax
call near ptr CTaskSimpleShakeFist__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_629154:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_6292ac
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_62919e:
cmp eax, 038Bh
jne near ptr loc_6292ac
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
je near ptr loc_629237
movsx eax, word ptr [eax + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 024h]
push 04Ch
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 4
je near ptr loc_6292ac
mov edx, dword ptr ds:[unk_859e34]
fld dword ptr [esp + 018h]
mov ecx, dword ptr ds:[unk_859e30]
fadd dword ptr ds:[fOne]
push 1
push 1
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push ecx
mov ecx, dword ptr [edx + 058Ch]
fstp dword ptr [esp]
push 03E8h
push 04E20h
push ecx
mov ecx, eax
call near ptr CTaskComplexMoveSeekEntity__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_629237:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 0Ch], 5
jmp near ptr loc_629323
loc_629252:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_6292ac
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_629297:
sub eax, 03E8h
je near ptr loc_62934e
sub eax, 3
je short loc_6292c0
sub eax, 012Bh
loc_6292ac:
xor eax, eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6292c0:
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
je short loc_62930d
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 6
je short loc_6292ac
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edx + 058Ch]
push 0
push 0
push 0
push ecx
mov ecx, eax
call near ptr CTaskComplexDestroyCar__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_62930d:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 0Ch], 7
loc_629323:
test eax, eax
je short loc_6292ac
mov edx, dword ptr [esi + 0Ch]
push 1
push 0
push 0
push 0
push -1
push edx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_62934e:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_6292ac
mov ecx, dword ptr [esi + 0Ch]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
