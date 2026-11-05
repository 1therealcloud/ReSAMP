.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FBB4__constructor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_685000:near
extern unk_858b8c:byte
extern unk_86fc2c:byte
extern unk_86fc30:byte
extern unk_870660:byte
public sub_685000
public loc_685072
public loc_6850d1
public loc_6850d3
public loc_685107
public loc_68514e
public loc_685150
.text segment byte public use32 'CODE'
sub_685000:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_685000
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 02C0h
push edi
jne short loc_685072
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_68514e
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_685072:
cmp ecx, 038Bh
jne near ptr loc_685107
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_6850d1
mov ecx, dword ptr ds:[unk_86fc30]
fld dword ptr ds:[unk_86fc2c]
mov edx, dword ptr ds:[unk_870660]
fmul dword ptr ds:[unk_858b8c]
push 0
push 0
push ecx
push edx
push ecx
mov ecx, dword ptr [esi + 0Ch]
fstp dword ptr [esp]
push 03E8h
push 0C350h
push ecx
mov ecx, eax
call near ptr CTask_86FBB4__constructor
jmp short loc_6850d3
loc_6850d1:
xor eax, eax
loc_6850d3:
add esi, 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
lea edi, [eax + 044h]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
or byte ptr [eax + 054h], 8
mov dword ptr [eax + 050h], 7
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_685107:
cmp ecx, 0CBh
jne short loc_685150
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_68514e
push 041000000h
push 0
push 0
push 0Ah
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_68514e:
xor eax, eax
loc_685150:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
