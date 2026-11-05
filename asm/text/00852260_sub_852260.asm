.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86ec2c:byte
extern unk_c18c14:byte
public sub_852260
.text segment byte public use32 'CODE'
sub_852260:
fld dword ptr ds:[unk_86ec2c]
fmul dword ptr ds:[unk_86ec2c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18c14]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
