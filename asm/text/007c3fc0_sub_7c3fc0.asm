.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8deb98:byte
public sub_7c3fc0
.text segment byte public use32 'CODE'
sub_7c3fc0:
pf2id mm2, mm0
pxor mm1, mm1
pi2fd mm2, mm2
movq mm3, mm2
pfsubr mm2, mm0
pfcmpgt mm1, mm2
movq mm0, qword ptr ds:[unk_8deb98]
pand mm0, mm1
pfsubr mm0, mm3
ret
.text ends
end
