.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6fa6a0
public loc_6fa6b6
public loc_6fa6bc
public loc_6fa6c2
.text segment byte public use32 'CODE'
sub_6fa6a0:
mov eax, dword ptr [esp + 4]
shr eax, 4
and eax, 3
dec eax
je short loc_6fa6c2
dec eax
je short loc_6fa6bc
dec eax
je short loc_6fa6b6
xor eax, eax
ret
loc_6fa6b6:
mov eax, 3
ret
loc_6fa6bc:
mov eax, 2
ret
loc_6fa6c2:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
