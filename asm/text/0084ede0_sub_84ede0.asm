.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8651b0:byte
extern unk_ba6738:byte
public sub_84ede0
.text segment byte public use32 'CODE'
sub_84ede0:
fld dword ptr ds:[unk_8651b0]
fmul dword ptr ds:[unk_8651b0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_ba6738]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
