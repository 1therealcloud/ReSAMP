.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4152c0
public loc_4152e0
public loc_4152ed
public loc_4152f0
public loc_4152ff
public loc_41530f
.text segment byte public use32 'CODE'
sub_4152c0:
mov edx, dword ptr [esp + 4]
test edx, edx
je short loc_4152ed
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_4152ed
mov eax, dword ptr [ecx + 0590h]
test eax, eax
jne short loc_4152f0
add ecx, 08E8h
loc_4152e0:
cmp dword ptr [ecx], edx
je short loc_41530f
inc eax
add ecx, 4
cmp eax, 4
jl short loc_4152e0
loc_4152ed:
xor al, al
ret
loc_4152f0:
cmp eax, 9
jne short loc_4152ed
xor eax, eax
add ecx, 07C0h
lea ecx, [ecx]
loc_4152ff:
cmp dword ptr [ecx], edx
je short loc_41530f
inc eax
add ecx, 4
cmp eax, 4
jl short loc_4152ff
xor al, al
ret
loc_41530f:
mov al, 1
ret
db 096h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
