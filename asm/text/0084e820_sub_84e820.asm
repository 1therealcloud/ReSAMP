.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_864e2c:byte
extern unk_b7cb94:byte
public sub_84e820
.text segment byte public use32 'CODE'
sub_84e820:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_864e2c]
fstp dword ptr ds:[unk_b7cb94]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
