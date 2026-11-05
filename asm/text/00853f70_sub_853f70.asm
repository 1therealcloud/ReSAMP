.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_871ff0:byte
extern unk_c228fc:byte
public sub_853f70
.text segment byte public use32 'CODE'
sub_853f70:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_871ff0]
fstp dword ptr ds:[unk_c228fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
