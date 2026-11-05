.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86bb10:byte
extern unk_c02bb8:byte
public sub_850700
.text segment byte public use32 'CODE'
sub_850700:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86bb10]
fstp dword ptr ds:[unk_c02bb8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
