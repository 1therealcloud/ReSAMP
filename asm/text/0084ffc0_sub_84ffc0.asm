.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86899c:byte
extern unk_bc4010:byte
public sub_84ffc0
.text segment byte public use32 'CODE'
sub_84ffc0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86899c]
fstp dword ptr ds:[unk_bc4010]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
