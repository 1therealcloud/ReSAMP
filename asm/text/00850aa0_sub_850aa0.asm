.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c118:byte
extern unk_c09198:byte
public sub_850aa0
.text segment byte public use32 'CODE'
sub_850aa0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86c118]
fstp dword ptr ds:[unk_c09198]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
