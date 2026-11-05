.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_870974:byte
extern unk_c196a8:byte
public sub_852d10
.text segment byte public use32 'CODE'
sub_852d10:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_870974]
fstp dword ptr ds:[unk_c196a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
