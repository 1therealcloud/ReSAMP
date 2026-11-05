.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_870d28:byte
extern unk_c19780:byte
public sub_852fd0
.text segment byte public use32 'CODE'
sub_852fd0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_870d28]
fstp dword ptr ds:[unk_c19780]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
