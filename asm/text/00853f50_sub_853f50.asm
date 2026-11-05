.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871ff4:byte
extern unk_c228f8:byte
public sub_853f50
.text segment byte public use32 'CODE'
sub_853f50:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_871ff4]
fstp dword ptr ds:[unk_c228f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
