.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86a418:byte
extern unk_bd0110:byte
public sub_850360
.text segment byte public use32 'CODE'
sub_850360:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86a418]
fstp dword ptr ds:[unk_bd0110]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
