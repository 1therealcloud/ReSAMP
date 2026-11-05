.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86ec2c:byte
extern unk_c18c0c:byte
public sub_852220
.text segment byte public use32 'CODE'
sub_852220:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86ec2c]
fstp dword ptr ds:[unk_c18c0c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
