.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87474c:byte
extern unk_c92124:byte
public sub_855f40
.text segment byte public use32 'CODE'
sub_855f40:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87474c]
fstp dword ptr ds:[unk_c92124]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
