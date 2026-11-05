.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c3e4:byte
extern unk_c09848:byte
public sub_850eb0
.text segment byte public use32 'CODE'
sub_850eb0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86c3e4]
fstp dword ptr ds:[unk_c09848]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
