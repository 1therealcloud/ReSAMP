.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _sub_634130:near
public _sub_618210
public loc_618261
.text segment byte public use32 'CODE'
_sub_618210:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 047Ch]
sub esp, 0Ch
push esi
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
xor esi, esi
cmp eax, esi
je short loc_618261
push esi
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
cmp eax, esi
je short loc_618261
lea ecx, [esp + 4]
push ecx
mov ecx, eax
call near ptr _sub_634130
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 018h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
pop esi
add esp, 0Ch
ret 8
loc_618261:
mov eax, dword ptr [esp + 018h]
mov dword ptr [eax + 8], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax], esi
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
