.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dec18:byte
extern unk_8dec28:byte
extern unk_8dec2c:byte
extern unk_8dec3c:byte
extern unk_8dec40:byte
extern unk_8dec44:byte
extern unk_8dec7c:byte
extern unk_8dec80:byte
extern unk_8dec84:byte
extern unk_8dec88:byte
extern unk_8dec8c:byte
extern unk_8decc8:byte
public sub_7c3e60
.text segment byte public use32 'CODE'
sub_7c3e60:
movd mm4, dword ptr ds:[unk_8dec7c]
movq mm6, mm0
movd mm1, dword ptr ds:[unk_8dec80]
movq mm5, mm0
movd mm3, dword ptr ds:[unk_8dec18]
pfmul mm4, mm0
pfcmpge mm6, mm1
movd mm1, dword ptr ds:[unk_8dec2c]
pand mm3, mm0
movd mm2, dword ptr ds:[unk_8dec84]
por mm3, mm1
movd mm7, dword ptr ds:[unk_8dec88]
pfadd mm4, mm3
movd mm1, dword ptr ds:[unk_8dec8c]
pf2id mm4, mm4
pfcmpge mm5, mm2
pi2fd mm3, mm4
pfmul mm7, mm3
pfmul mm1, mm3
movd mm3, dword ptr ds:[unk_8dec44]
pfsub mm0, mm7
movd mm7, dword ptr ds:[unk_8dec40]
pfsub mm0, mm1
movq mm1, mm0
pfmul mm0, mm0
movq mm2, mm0
pfadd mm0, mm3
movq mm3, mm2
pfmul mm2, mm7
movd mm7, dword ptr ds:[unk_8dec3c]
pfadd mm2, mm7
pfmul mm2, mm1
pfsub mm0, mm2
pfrcp mm1, mm0
pfrcpit1 mm0, mm1
pfadd mm2, mm2
movd mm3, dword ptr ds:[unk_8dec28]
pfrcpit2 mm0, mm1
pslld mm4, 017h
pfmul mm2, mm0
movd mm0, dword ptr ds:[unk_8decc8]
pfadd mm2, mm3
pand mm0, mm6
paddd mm2, mm4
pand mm2, mm5
pandn mm6, mm2
por mm0, mm2
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
.text ends
end
