.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86328c:byte
extern unk_b7016c:byte
public sub_84d800
.text segment byte public use32 'CODE'
sub_84d800:
fld dword ptr ds:[unk_86328c]
fmul dword ptr ds:[unk_86328c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b7016c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
