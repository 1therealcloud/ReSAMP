.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_868b2c:byte
extern unk_bc40c4:byte
public sub_850180
.text segment byte public use32 'CODE'
sub_850180:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_868b2c]
fstp dword ptr ds:[unk_bc40c4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
