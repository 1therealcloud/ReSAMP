.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_870190:byte
extern unk_c18d48:byte
public sub_852840
.text segment byte public use32 'CODE'
sub_852840:
fld qword ptr ds:[unk_870190]
fcos
fstp dword ptr ds:[unk_c18d48]
ret
db 090h
.text ends
end
