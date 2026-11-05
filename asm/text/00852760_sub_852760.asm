.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86f824:byte
extern unk_c18d20:byte
public sub_852760
.text segment byte public use32 'CODE'
sub_852760:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86f824]
fstp dword ptr ds:[unk_c18d20]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
