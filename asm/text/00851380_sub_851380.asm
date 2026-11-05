.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c85c:byte
extern unk_c0afc8:byte
public sub_851380
.text segment byte public use32 'CODE'
sub_851380:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86c85c]
fstp dword ptr ds:[unk_c0afc8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
