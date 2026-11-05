.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9691ec:byte
extern unk_969374:byte
public sub_43aac0
public loc_43aac5
public loc_43aad7
.text segment byte public use32 'CODE'
sub_43aac0:
mov eax, offset unk_9691ec
loc_43aac5:
cmp dword ptr [eax], 0
jne short loc_43aad7
add eax, 01Ch
cmp eax, offset unk_969374
jl short loc_43aac5
xor al, al
ret
loc_43aad7:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
