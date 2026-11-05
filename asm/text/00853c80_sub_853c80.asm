.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_871d44:byte
extern unk_c1cb48:byte
public sub_853c80
.text segment byte public use32 'CODE'
sub_853c80:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_871d44]
fstp dword ptr ds:[unk_c1cb48]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
