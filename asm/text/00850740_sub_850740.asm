.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86bb10:byte
extern unk_c02bc0:byte
public sub_850740
.text segment byte public use32 'CODE'
sub_850740:
fld dword ptr ds:[unk_86bb10]
fmul dword ptr ds:[unk_86bb10]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c02bc0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
