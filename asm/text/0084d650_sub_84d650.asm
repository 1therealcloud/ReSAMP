.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_862f08:byte
extern unk_b6ec90:byte
public sub_84d650
.text segment byte public use32 'CODE'
sub_84d650:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_862f08]
fstp dword ptr ds:[unk_b6ec90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
