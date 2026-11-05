.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858f08:byte
extern unk_8d3940:byte
extern unk_c279cc:byte
public sub_8540b0
.text segment byte public use32 'CODE'
sub_8540b0:
fld dword ptr ds:[unk_858f08]
fdiv dword ptr ds:[unk_8d3940]
fstp dword ptr ds:[unk_c279cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
