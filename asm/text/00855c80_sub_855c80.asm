.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872c98:byte
extern unk_c8a820:byte
public sub_855c80
.text segment byte public use32 'CODE'
sub_855c80:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872c98]
fstp dword ptr ds:[unk_c8a820]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
