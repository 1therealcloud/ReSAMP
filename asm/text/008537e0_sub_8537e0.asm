.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871650:byte
extern unk_c1c87c:byte
public sub_8537e0
.text segment byte public use32 'CODE'
sub_8537e0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_871650]
fstp dword ptr ds:[unk_c1c87c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
