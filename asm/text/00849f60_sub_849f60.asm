.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859a68:byte
extern unk_96ea90:byte
public sub_849f60
.text segment byte public use32 'CODE'
sub_849f60:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859a68]
fstp dword ptr ds:[unk_96ea90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
