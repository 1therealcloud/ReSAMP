.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858c5c:byte
extern unk_969040:byte
public sub_8496e0
.text segment byte public use32 'CODE'
sub_8496e0:
fld dword ptr ds:[unk_858c5c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_969040]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
