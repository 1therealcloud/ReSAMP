.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87288c:byte
extern unk_c6e99c:byte
public sub_854cf0
.text segment byte public use32 'CODE'
sub_854cf0:
fld dword ptr ds:[unk_87288c]
fmul dword ptr ds:[unk_87288c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c6e99c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
