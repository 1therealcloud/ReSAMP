.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86cf0c:byte
extern unk_c0b1d8:byte
public sub_851600
.text segment byte public use32 'CODE'
sub_851600:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86cf0c]
fstp dword ptr ds:[unk_c0b1d8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
