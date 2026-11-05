.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_8e3eec:byte
extern unk_8e3ef0:byte
public sub_848f90
.text segment byte public use32 'CODE'
sub_848f90:
fld dword ptr ds:[unk_8e3eec]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_8e3ef0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
