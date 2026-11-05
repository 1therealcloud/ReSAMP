.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4e00
public loc_7d4e23
.text segment byte public use32 'CODE'
sub_7d4e00:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4e23
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4e23
mov ecx, dword ptr [eax + 8]
test ch, 1
je short loc_7d4e23
mov cl, byte ptr [eax + 06Ch]
test cl, cl
jne short loc_7d4e23
mov eax, dword ptr [eax + 064h]
ret
loc_7d4e23:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
