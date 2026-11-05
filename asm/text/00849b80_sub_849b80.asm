.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859538:byte
extern unk_96a7e8:byte
public sub_849b80
.text segment byte public use32 'CODE'
sub_849b80:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859538]
fstp dword ptr ds:[unk_96a7e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
