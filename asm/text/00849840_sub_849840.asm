.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_858c70:byte
extern unk_96906c:byte
public sub_849840
.text segment byte public use32 'CODE'
sub_849840:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_858c70]
fstp dword ptr ds:[unk_96906c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
