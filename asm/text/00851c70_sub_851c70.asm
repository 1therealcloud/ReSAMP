.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86d2dc:byte
extern unk_c17024:byte
public sub_851c70
.text segment byte public use32 'CODE'
sub_851c70:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86d2dc]
fstp dword ptr ds:[unk_c17024]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
