.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859538:byte
extern unk_96a7f0:byte
public sub_849bc0
.text segment byte public use32 'CODE'
sub_849bc0:
fld dword ptr ds:[unk_859538]
fmul dword ptr ds:[unk_859538]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96a7f0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
