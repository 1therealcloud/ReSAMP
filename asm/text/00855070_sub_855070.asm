.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872980:byte
extern unk_c78600:byte
public sub_855070
.text segment byte public use32 'CODE'
sub_855070:
fld dword ptr ds:[unk_872980]
fmul dword ptr ds:[unk_872980]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c78600]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
