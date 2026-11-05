.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c8ac:byte
extern unk_c0b044:byte
public sub_851460
.text segment byte public use32 'CODE'
sub_851460:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c8ac]
fstp dword ptr ds:[unk_c0b044]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
