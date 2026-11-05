.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c70:byte
extern unk_96905c:byte
public sub_8497c0
.text segment byte public use32 'CODE'
sub_8497c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_858c70]
fstp dword ptr ds:[unk_96905c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
