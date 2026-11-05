.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85981c:byte
extern unk_96a8c8:byte
public sub_849c80
.text segment byte public use32 'CODE'
sub_849c80:
fld dword ptr ds:[unk_85981c]
fmul dword ptr ds:[unk_85981c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96a8c8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
