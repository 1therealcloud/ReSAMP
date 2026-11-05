.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_864e94:byte
extern unk_b7cd8c:byte
public sub_84e920
.text segment byte public use32 'CODE'
sub_84e920:
fld dword ptr ds:[unk_864e94]
fmul dword ptr ds:[unk_864e94]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b7cd8c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
