.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8585c0:byte
extern unk_858630:byte
extern unk_8e3ef4:byte
public sub_848fb0
.text segment byte public use32 'CODE'
sub_848fb0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8585c0]
fstp dword ptr ds:[unk_8e3ef4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
