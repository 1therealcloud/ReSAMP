.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859984:byte
extern unk_96c030:byte
public sub_849df0
.text segment byte public use32 'CODE'
sub_849df0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859984]
fstp dword ptr ds:[unk_96c030]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
