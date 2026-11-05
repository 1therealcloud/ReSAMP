.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f43c:byte
extern unk_c18cc0:byte
public sub_852560
.text segment byte public use32 'CODE'
sub_852560:
fld dword ptr ds:[unk_86f43c]
fmul dword ptr ds:[unk_86f43c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18cc0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
