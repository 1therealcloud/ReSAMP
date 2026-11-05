.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86e674:byte
extern unk_c18bfc:byte
public sub_8521a0
.text segment byte public use32 'CODE'
sub_8521a0:
fld dword ptr ds:[unk_86e674]
fmul dword ptr ds:[unk_86e674]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18bfc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
