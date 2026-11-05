.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c270:byte
extern unk_c09298:byte
public sub_850d50
.text segment byte public use32 'CODE'
sub_850d50:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c270]
fstp dword ptr ds:[unk_c09298]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
