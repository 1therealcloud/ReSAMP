.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4dd0
public loc_7d4df2
.text segment byte public use32 'CODE'
sub_7d4dd0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4df2
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4df2
mov ecx, dword ptr [eax + 8]
test ch, 1
je short loc_7d4df2
cmp byte ptr [eax + 06Ch], 1
jne short loc_7d4df2
mov eax, dword ptr [eax + 068h]
ret
loc_7d4df2:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
