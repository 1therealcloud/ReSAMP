.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d318c:byte
extern unk_8d3190:byte
extern unk_8d3194:byte
extern unk_8d3198:byte
extern unk_8d319c:byte
extern unk_8d31a0:byte
extern unk_c1c208:byte
extern unk_c1c20c:byte
extern unk_c1c210:byte
public sub_853540
.text segment byte public use32 'CODE'
sub_853540:
fld dword ptr ds:[unk_8d3198]
fsub dword ptr ds:[unk_8d318c]
fstp dword ptr ds:[unk_c1c208]
fld dword ptr ds:[unk_8d319c]
fsub dword ptr ds:[unk_8d3190]
fstp dword ptr ds:[unk_c1c20c]
fld dword ptr ds:[unk_8d31a0]
fsub dword ptr ds:[unk_8d3194]
fstp dword ptr ds:[unk_c1c210]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
