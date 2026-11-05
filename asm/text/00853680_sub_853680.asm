.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8714b4:byte
extern unk_c1c82c:byte
public sub_853680
.text segment byte public use32 'CODE'
sub_853680:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8714b4]
fstp dword ptr ds:[unk_c1c82c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
