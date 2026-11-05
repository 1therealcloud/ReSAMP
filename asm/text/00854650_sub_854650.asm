.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872524:byte
extern unk_c3e044:byte
public sub_854650
.text segment byte public use32 'CODE'
sub_854650:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872524]
fstp dword ptr ds:[unk_c3e044]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
