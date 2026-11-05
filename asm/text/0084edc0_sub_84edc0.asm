.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8651ac:byte
extern unk_ba6734:byte
public sub_84edc0
.text segment byte public use32 'CODE'
sub_84edc0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8651ac]
fstp dword ptr ds:[unk_ba6734]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
