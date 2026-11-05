.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_860ae4:byte
extern unk_b6ba10:byte
public sub_84cdb0
.text segment byte public use32 'CODE'
sub_84cdb0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_860ae4]
fstp dword ptr ds:[unk_b6ba10]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
