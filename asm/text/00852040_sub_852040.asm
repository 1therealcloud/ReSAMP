.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86db20:byte
extern unk_c178dc:byte
public sub_852040
.text segment byte public use32 'CODE'
sub_852040:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86db20]
fstp dword ptr ds:[unk_c178dc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
