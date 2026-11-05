.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866e70:byte
extern unk_bb4a4c:byte
public sub_84fb00
.text segment byte public use32 'CODE'
sub_84fb00:
fld dword ptr ds:[unk_866e70]
fmul dword ptr ds:[unk_866e70]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb4a4c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
