.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8722f0:byte
extern unk_c2b980:byte
public sub_8541d0
.text segment byte public use32 'CODE'
sub_8541d0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8722f0]
fstp dword ptr ds:[unk_c2b980]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
