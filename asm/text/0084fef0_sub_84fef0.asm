.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bc1c6c:byte
extern unk_bc1c70:byte
public sub_84fef0
.text segment byte public use32 'CODE'
sub_84fef0:
fld dword ptr ds:[unk_bc1c6c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bc1c70]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
