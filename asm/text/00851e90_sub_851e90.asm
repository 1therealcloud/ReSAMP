.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d500:byte
extern unk_c170bc:byte
public sub_851e90
.text segment byte public use32 'CODE'
sub_851e90:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86d500]
fstp dword ptr ds:[unk_c170bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
