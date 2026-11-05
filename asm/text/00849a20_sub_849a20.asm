.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8594a4:byte
extern unk_969a2c:byte
public sub_849a20
.text segment byte public use32 'CODE'
sub_849a20:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8594a4]
fstp dword ptr ds:[unk_969a2c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
