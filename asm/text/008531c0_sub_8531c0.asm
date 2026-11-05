.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_870e18:byte
extern unk_c1a308:byte
public sub_8531c0
.text segment byte public use32 'CODE'
sub_8531c0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_870e18]
fstp dword ptr ds:[unk_c1a308]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
