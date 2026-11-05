.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4e30
public loc_7d4e53
.text segment byte public use32 'CODE'
sub_7d4e30:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4e53
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4e53
mov ecx, dword ptr [eax + 8]
test ch, 1
je short loc_7d4e53
mov cl, byte ptr [eax + 06Ch]
test cl, cl
jne short loc_7d4e53
mov eax, dword ptr [eax + 068h]
ret
loc_7d4e53:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
