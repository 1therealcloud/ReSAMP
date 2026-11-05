.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c658:byte
extern unk_c098a0:byte
public sub_851050
.text segment byte public use32 'CODE'
sub_851050:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86c658]
fstp dword ptr ds:[unk_c098a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
