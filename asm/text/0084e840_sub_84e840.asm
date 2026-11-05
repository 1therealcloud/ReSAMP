.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_864e28:byte
extern unk_b7cb98:byte
public sub_84e840
.text segment byte public use32 'CODE'
sub_84e840:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_864e28]
fstp dword ptr ds:[unk_b7cb98]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
