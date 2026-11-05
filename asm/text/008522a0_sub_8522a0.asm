.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86ec2c:byte
extern unk_c18c1c:byte
public sub_8522a0
.text segment byte public use32 'CODE'
sub_8522a0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86ec2c]
fstp dword ptr ds:[unk_c18c1c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
