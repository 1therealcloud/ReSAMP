.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859afc:byte
extern unk_97d650:byte
public sub_84a280
.text segment byte public use32 'CODE'
sub_84a280:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859afc]
fstp dword ptr ds:[unk_97d650]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
