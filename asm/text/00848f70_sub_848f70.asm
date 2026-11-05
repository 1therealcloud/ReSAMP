.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8585c0:byte
extern unk_8e3eec:byte
public sub_848f70
.text segment byte public use32 'CODE'
sub_848f70:
fld dword ptr ds:[unk_8585c0]
fmul dword ptr ds:[unk_8585c0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_8e3eec]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
