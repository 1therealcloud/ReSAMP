.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c197bc:byte
extern unk_c197c0:byte
public sub_853130
.text segment byte public use32 'CODE'
sub_853130:
fld dword ptr ds:[unk_c197bc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c197c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
