.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866fe4:byte
extern unk_bb7ca4:byte
public sub_84fd60
.text segment byte public use32 'CODE'
sub_84fd60:
fld dword ptr ds:[unk_866fe4]
fmul dword ptr ds:[unk_866fe4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb7ca4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
