.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8729b8:byte
extern unk_c7c738:byte
public sub_8552b0
.text segment byte public use32 'CODE'
sub_8552b0:
fld dword ptr ds:[unk_8729b8]
fmul dword ptr ds:[unk_8729b8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c7c738]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
