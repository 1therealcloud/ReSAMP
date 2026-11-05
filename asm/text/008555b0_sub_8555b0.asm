.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872a9c:byte
extern unk_c87ad8:byte
public sub_8555b0
.text segment byte public use32 'CODE'
sub_8555b0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872a9c]
fstp dword ptr ds:[unk_c87ad8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
