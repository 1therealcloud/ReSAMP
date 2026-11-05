.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87298c:byte
extern unk_c799bc:byte
public sub_855130
.text segment byte public use32 'CODE'
sub_855130:
fld dword ptr ds:[unk_87298c]
fmul dword ptr ds:[unk_87298c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c799bc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
