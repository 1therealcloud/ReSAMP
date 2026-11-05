.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872a70:byte
extern unk_c81358:byte
public sub_8554f0
.text segment byte public use32 'CODE'
sub_8554f0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872a70]
fstp dword ptr ds:[unk_c81358]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
