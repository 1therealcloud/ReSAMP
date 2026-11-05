.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86d614:byte
extern unk_c177c0:byte
public sub_851f70
.text segment byte public use32 'CODE'
sub_851f70:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86d614]
fstp dword ptr ds:[unk_c177c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
