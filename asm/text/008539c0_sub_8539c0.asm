.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8717d0:byte
extern unk_c1cacc:byte
public sub_8539c0
.text segment byte public use32 'CODE'
sub_8539c0:
fld dword ptr ds:[unk_8717d0]
fmul dword ptr ds:[unk_8717d0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1cacc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
