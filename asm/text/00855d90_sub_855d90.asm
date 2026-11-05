.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872ce0:byte
extern unk_c8aaa8:byte
public sub_855d90
.text segment byte public use32 'CODE'
sub_855d90:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872ce0]
fstp dword ptr ds:[unk_c8aaa8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
