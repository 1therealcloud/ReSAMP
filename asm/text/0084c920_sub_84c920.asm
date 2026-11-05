.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85f25c:byte
extern unk_b61c24:byte
public sub_84c920
.text segment byte public use32 'CODE'
sub_84c920:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85f25c]
fstp dword ptr ds:[unk_b61c24]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
