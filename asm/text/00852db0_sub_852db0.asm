.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870a60:byte
extern unk_c196bc:byte
public sub_852db0
.text segment byte public use32 'CODE'
sub_852db0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870a60]
fstp dword ptr ds:[unk_c196bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
