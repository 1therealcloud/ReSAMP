.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86d29c:byte
extern unk_c10290:byte
public sub_8519f0
.text segment byte public use32 'CODE'
sub_8519f0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86d29c]
fstp dword ptr ds:[unk_c10290]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
