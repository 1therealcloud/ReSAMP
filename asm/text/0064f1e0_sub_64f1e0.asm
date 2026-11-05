.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64f1e0
public loc_64f218
public loc_64f21e
public loc_64f22c
public loc_64f230
.text segment byte public use32 'CODE'
sub_64f1e0:
mov eax, dword ptr [esp + 4]
cmp dword ptr [eax + 0590h], 9
je short loc_64f21e
mov eax, dword ptr [eax + 0384h]
mov ecx, dword ptr [eax + 0CCh]
shr ecx, 9
test cl, 1
jne short loc_64f21e
mov eax, dword ptr [esp + 8]
sub eax, 8
je short loc_64f230
dec eax
je short loc_64f218
sub eax, 2
jne short loc_64f22c
mov eax, 1
ret
loc_64f218:
mov eax, 2
ret
loc_64f21e:
mov eax, dword ptr [esp + 8]
sub eax, 9
je short loc_64f230
sub eax, 2
je short loc_64f230
loc_64f22c:
or eax, 0FFFFFFFFh
ret
loc_64f230:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
