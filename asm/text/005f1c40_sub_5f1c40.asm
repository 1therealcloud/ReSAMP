.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern fOne:byte
extern sub_5f1b70:near
extern unk_858f34:byte
public sub_5f1c40
public loc_5f1c53
public loc_5f1c56
public loc_5f1c92
.text segment byte public use32 'CODE'
sub_5f1c40:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 014h]
sub esp, 0Ch
test eax, eax
je short loc_5f1c53
add eax, 030h
jmp short loc_5f1c56
loc_5f1c53:
lea eax, [ecx + 4]
loc_5f1c56:
fld dword ptr [eax + 8]
push 1
fadd dword ptr ds:[unk_858f34]
fld dword ptr [eax + 4]
mov eax, dword ptr [eax]
mov dword ptr [esp + 4], eax
fstp dword ptr [esp + 8]
mov eax, dword ptr [ecx + 047Ch]
lea ecx, [eax + 4]
fstp dword ptr [esp + 0Ch]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_5f1c92
fld dword ptr [esp + 8]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 8]
loc_5f1c92:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
push ecx
lea edx, [esp + 4]
push edx
push eax
call near ptr sub_5f1b70
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
