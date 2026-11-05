.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c6b4:byte
extern unk_c098f8:byte
public sub_8511f0
.text segment byte public use32 'CODE'
sub_8511f0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c6b4]
fstp dword ptr ds:[unk_c098f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
