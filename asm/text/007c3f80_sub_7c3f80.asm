.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8deb98:byte
extern unk_8debc0:byte
public sub_7c3f80
.text segment byte public use32 'CODE'
sub_7c3f80:
pxor mm4, mm4
movq mm3, qword ptr ds:[unk_8debc0]
pf2id mm2, mm0
movq mm1, qword ptr ds:[unk_8deb98]
pi2fd mm2, mm2
pand mm3, mm0
pfsub mm0, mm2
pfcmpgt mm0, mm4
pand mm0, mm1
por mm2, mm3
por mm0, mm3
pfadd mm0, mm2
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
.text ends
end
