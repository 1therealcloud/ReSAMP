.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d488:byte
extern unk_c170ac:byte
public sub_851e10
.text segment byte public use32 'CODE'
sub_851e10:
fld dword ptr ds:[unk_86d488]
fmul dword ptr ds:[unk_86d488]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c170ac]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
