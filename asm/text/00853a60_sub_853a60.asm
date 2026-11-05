.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8718f8:byte
extern unk_c1caec:byte
public sub_853a60
.text segment byte public use32 'CODE'
sub_853a60:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8718f8]
fstp dword ptr ds:[unk_c1caec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
