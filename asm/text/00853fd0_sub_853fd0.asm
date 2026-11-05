.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_871ff4:byte
extern unk_c22908:byte
public sub_853fd0
.text segment byte public use32 'CODE'
sub_853fd0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_871ff4]
fstp dword ptr ds:[unk_c22908]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
