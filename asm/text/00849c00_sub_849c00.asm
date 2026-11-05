.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859538:byte
extern unk_96a7f8:byte
public sub_849c00
.text segment byte public use32 'CODE'
sub_849c00:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859538]
fstp dword ptr ds:[unk_96a7f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
