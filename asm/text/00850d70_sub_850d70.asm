.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c274:byte
extern unk_c0929c:byte
public sub_850d70
.text segment byte public use32 'CODE'
sub_850d70:
fld dword ptr ds:[unk_86c274]
fmul dword ptr ds:[unk_86c274]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0929c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
