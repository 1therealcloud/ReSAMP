.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c70:byte
extern unk_969064:byte
public sub_849800
.text segment byte public use32 'CODE'
sub_849800:
fld dword ptr ds:[unk_858c70]
fmul dword ptr ds:[unk_858c70]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_969064]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
