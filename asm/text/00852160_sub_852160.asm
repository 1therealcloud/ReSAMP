.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86e674:byte
extern unk_c18bf4:byte
public sub_852160
.text segment byte public use32 'CODE'
sub_852160:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86e674]
fstp dword ptr ds:[unk_c18bf4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
