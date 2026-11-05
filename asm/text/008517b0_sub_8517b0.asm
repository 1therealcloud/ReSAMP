.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86d088:byte
extern unk_c0bc20:byte
public sub_8517b0
.text segment byte public use32 'CODE'
sub_8517b0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86d088]
fstp dword ptr ds:[unk_c0bc20]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
