.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872c14:byte
extern unk_c8a7cc:byte
public sub_855bc0
.text segment byte public use32 'CODE'
sub_855bc0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872c14]
fstp dword ptr ds:[unk_c8a7cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
