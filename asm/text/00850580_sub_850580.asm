.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86b960:byte
extern unk_c02b88:byte
public sub_850580
.text segment byte public use32 'CODE'
sub_850580:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86b960]
fstp dword ptr ds:[unk_c02b88]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
