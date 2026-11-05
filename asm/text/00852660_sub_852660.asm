.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86f644:byte
extern unk_c18ce0:byte
public sub_852660
.text segment byte public use32 'CODE'
sub_852660:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86f644]
fstp dword ptr ds:[unk_c18ce0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
