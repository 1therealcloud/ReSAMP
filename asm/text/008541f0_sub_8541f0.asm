.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8722f4:byte
extern unk_c2b984:byte
public sub_8541f0
.text segment byte public use32 'CODE'
sub_8541f0:
fld dword ptr ds:[unk_8722f4]
fmul dword ptr ds:[unk_8722f4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c2b984]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
