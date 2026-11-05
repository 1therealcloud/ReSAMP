.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8639a0:byte
extern unk_b71828:byte
public sub_84dc50
.text segment byte public use32 'CODE'
sub_84dc50:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8639a0]
fstp dword ptr ds:[unk_b71828]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
