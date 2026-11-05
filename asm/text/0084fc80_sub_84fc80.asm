.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866f44:byte
extern unk_bb4a80:byte
public sub_84fc80
.text segment byte public use32 'CODE'
sub_84fc80:
fld dword ptr ds:[unk_866f44]
fmul dword ptr ds:[unk_866f44]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb4a80]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
