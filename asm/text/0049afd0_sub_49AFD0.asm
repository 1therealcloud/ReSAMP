.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats10ModifyStatEtf:near
public _sub_49AFD0
public loc_49afe3
public loc_49aff0
public loc_49b001
.text segment byte public use32 'CODE'
_sub_49AFD0:
mov eax, dword ptr [esp + 4]
cmp eax, -1
je short loc_49b001
cmp eax, 042h
je short loc_49afe3
cmp eax, 050h
jne short loc_49aff0
loc_49afe3:
mov ecx, dword ptr [esp + 8]
lea ecx, [ecx + ecx*4]
shl ecx, 1
mov dword ptr [esp + 8], ecx
loc_49aff0:
fild dword ptr [esp + 8]
push ecx
fstp dword ptr [esp]
push eax
call near ptr _ZN6CStats10ModifyStatEtf
add esp, 8
loc_49b001:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
