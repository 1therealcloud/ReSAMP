.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c4ac62:byte
extern unk_c4b6e2:byte
public sub_707770
public loc_707775
.text segment byte public use32 'CODE'
sub_707770:
mov eax, offset unk_c4ac62
loc_707775:
mov byte ptr [eax], 0
add eax, 038h
cmp eax, offset unk_c4b6e2
jl short loc_707775
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
