.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d618:byte
extern unk_c177c4:byte
public sub_851f90
.text segment byte public use32 'CODE'
sub_851f90:
fld dword ptr ds:[unk_86d618]
fmul dword ptr ds:[unk_86d618]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c177c4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
