.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872b64:byte
extern unk_c888cc:byte
public sub_8559c0
.text segment byte public use32 'CODE'
sub_8559c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872b64]
fstp dword ptr ds:[unk_c888cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
