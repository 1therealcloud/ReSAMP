.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85aacc:byte
extern unk_a9afac:byte
public sub_84b9d0
.text segment byte public use32 'CODE'
sub_84b9d0:
fld dword ptr ds:[unk_85aacc]
fmul dword ptr ds:[unk_85aacc]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9afac]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
