.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872b50:byte
extern unk_c88730:byte
public sub_8558a0
.text segment byte public use32 'CODE'
sub_8558a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872b50]
fstp dword ptr ds:[unk_c88730]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
