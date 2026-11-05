.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872b08:byte
extern unk_c8806c:byte
public sub_855780
.text segment byte public use32 'CODE'
sub_855780:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872b08]
fstp dword ptr ds:[unk_c8806c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
