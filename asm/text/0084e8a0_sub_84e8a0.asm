.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_864e2c:byte
extern unk_b7cba4:byte
public sub_84e8a0
.text segment byte public use32 'CODE'
sub_84e8a0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_864e2c]
fstp dword ptr ds:[unk_b7cba4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
