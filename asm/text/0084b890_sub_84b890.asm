.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85aaac:byte
extern unk_a9af84:byte
public sub_84b890
.text segment byte public use32 'CODE'
sub_84b890:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85aaac]
fstp dword ptr ds:[unk_a9af84]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
