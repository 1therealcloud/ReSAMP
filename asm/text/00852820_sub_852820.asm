.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86fc70:byte
extern unk_c18d44:byte
public sub_852820
.text segment byte public use32 'CODE'
sub_852820:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86fc70]
fstp dword ptr ds:[unk_c18d44]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
