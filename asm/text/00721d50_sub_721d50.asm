.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c7c760:byte
extern unk_c7ca20:byte
public sub_721d50
public loc_721d55
.text segment byte public use32 'CODE'
sub_721d50:
mov eax, offset unk_c7c760
loc_721d55:
mov byte ptr [eax], 0
add eax, 02Ch
cmp eax, offset unk_c7ca20
jl short loc_721d55
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
