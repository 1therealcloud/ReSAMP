.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870978:byte
extern unk_c196ac:byte
public sub_852d30
.text segment byte public use32 'CODE'
sub_852d30:
fld dword ptr ds:[unk_870978]
fmul dword ptr ds:[unk_870978]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c196ac]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
