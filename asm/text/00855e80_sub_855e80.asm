.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872ea8:byte
extern unk_c8cdd8:byte
public sub_855e80
.text segment byte public use32 'CODE'
sub_855e80:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872ea8]
fstp dword ptr ds:[unk_c8cdd8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
