.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870978:byte
extern unk_c196b4:byte
public sub_852d70
.text segment byte public use32 'CODE'
sub_852d70:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870978]
fstp dword ptr ds:[unk_c196b4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
