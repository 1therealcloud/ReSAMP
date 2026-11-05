.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86a468:byte
extern unk_86ab84:byte
extern unk_bd0134:byte
public sub_850460
.text segment byte public use32 'CODE'
sub_850460:
fld dword ptr ds:[unk_86ab84]
fsub dword ptr ds:[unk_86a468]
fstp dword ptr ds:[unk_bd0134]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
