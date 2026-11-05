.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4cf0
public loc_7d4d11
.text segment byte public use32 'CODE'
sub_7d4cf0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4d11
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4d11
mov cl, byte ptr [eax + 8]
test cl, cl
jns short loc_7d4d11
cmp byte ptr [eax + 078h], 1
jne short loc_7d4d11
mov eax, dword ptr [eax + 074h]
ret
loc_7d4d11:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
