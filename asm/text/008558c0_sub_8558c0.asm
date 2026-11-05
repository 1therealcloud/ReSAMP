.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872b54:byte
extern unk_c88734:byte
public sub_8558c0
.text segment byte public use32 'CODE'
sub_8558c0:
fld dword ptr ds:[unk_872b54]
fmul dword ptr ds:[unk_872b54]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c88734]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
