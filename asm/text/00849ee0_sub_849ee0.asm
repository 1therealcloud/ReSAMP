.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859a68:byte
extern unk_96ea80:byte
public sub_849ee0
.text segment byte public use32 'CODE'
sub_849ee0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859a68]
fstp dword ptr ds:[unk_96ea80]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
