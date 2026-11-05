.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c64c:byte
extern unk_c09880:byte
public sub_850f90
.text segment byte public use32 'CODE'
sub_850f90:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86c64c]
fstp dword ptr ds:[unk_c09880]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
