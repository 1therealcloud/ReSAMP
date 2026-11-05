.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870e04:byte
extern unk_c19788:byte
public sub_853010
.text segment byte public use32 'CODE'
sub_853010:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870e04]
fstp dword ptr ds:[unk_c19788]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
