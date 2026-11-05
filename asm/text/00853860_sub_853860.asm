.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_871650:byte
extern unk_c1c88c:byte
public sub_853860
.text segment byte public use32 'CODE'
sub_853860:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_871650]
fstp dword ptr ds:[unk_c1c88c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
