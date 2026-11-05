.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872eac:byte
extern unk_c8cdcc:byte
public sub_855ea0
.text segment byte public use32 'CODE'
sub_855ea0:
fld dword ptr ds:[unk_872eac]
fmul dword ptr ds:[unk_872eac]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c8cdcc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
