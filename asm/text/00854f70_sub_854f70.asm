.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872950:byte
extern unk_c73c40:byte
public sub_854f70
.text segment byte public use32 'CODE'
sub_854f70:
fld dword ptr ds:[unk_872950]
fmul dword ptr ds:[unk_872950]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c73c40]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
