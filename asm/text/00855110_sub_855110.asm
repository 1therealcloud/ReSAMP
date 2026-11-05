.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872988:byte
extern unk_c799b8:byte
public sub_855110
.text segment byte public use32 'CODE'
sub_855110:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872988]
fstp dword ptr ds:[unk_c799b8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
