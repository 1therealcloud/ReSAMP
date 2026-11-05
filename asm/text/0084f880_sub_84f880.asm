.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d8c:byte
extern unk_bb3df4:byte
public sub_84f880
.text segment byte public use32 'CODE'
sub_84f880:
fld dword ptr ds:[unk_866d8c]
fmul dword ptr ds:[unk_866d8c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bb3df4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
