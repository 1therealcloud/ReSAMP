.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4da030
public loc_4da043
.text segment byte public use32 'CODE'
sub_4da030:
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 1
jbe short loc_4da043
cmp al, 5
jae short loc_4da043
mov eax, 1
ret
loc_4da043:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
