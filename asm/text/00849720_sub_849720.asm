.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858c60:byte
extern unk_969048:byte
public sub_849720
.text segment byte public use32 'CODE'
sub_849720:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858c60]
fstp dword ptr ds:[unk_969048]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
