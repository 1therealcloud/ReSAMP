.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8722fc:byte
extern unk_c2b998:byte
public sub_854290
.text segment byte public use32 'CODE'
sub_854290:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8722fc]
fstp dword ptr ds:[unk_c2b998]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
