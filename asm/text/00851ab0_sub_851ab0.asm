.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d2c4:byte
extern unk_c15434:byte
public sub_851ab0
.text segment byte public use32 'CODE'
sub_851ab0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86d2c4]
fstp dword ptr ds:[unk_c15434]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
