.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern dummy_634120:near
public sub_6181d0
public loc_6181ff
.text segment byte public use32 'CODE'
sub_6181d0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6181ff
push 0
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
je short loc_6181ff
mov ecx, eax
call near ptr dummy_634120
ret 4
loc_6181ff:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
