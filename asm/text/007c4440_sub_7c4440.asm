.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dec20:byte
extern unk_8dec24:byte
extern unk_8dec28:byte
extern unk_8dec30:byte
extern unk_8dec90:byte
extern unk_8dec94:byte
extern unk_8dec98:byte
extern unk_8dec9c:byte
extern unk_8deca0:byte
extern unk_8deca4:byte
extern unk_8deca8:byte
extern unk_8decac:byte
extern unk_8decb0:byte
extern unk_8decb4:byte
extern unk_8decb8:byte
extern unk_8decbc:byte
extern unk_8decc0:byte
extern unk_8decc4:byte
extern unk_8decc8:byte
public sub_7c4440
.text segment byte public use32 'CODE'
sub_7c4440:
movq mm6, mm1
pf2id mm6, mm6
pslld mm6, 01Fh
pand mm6, mm0
movd mm5, dword ptr ds:[unk_8dec20]
movq mm4, mm0
movd mm2, dword ptr ds:[unk_8dec24]
pand mm0, mm5
movd mm3, dword ptr ds:[unk_8dec28]
pand mm4, mm2
por mm0, mm3
movd mm3, dword ptr ds:[unk_8dec90]
psrld mm4, 017h
movq mm2, mm0
pxor mm5, mm5
pcmpgtd mm0, mm3
pcmpeqd mm5, mm4
movd mm3, dword ptr ds:[unk_8dec94]
psubd mm4, mm0
pand mm0, mm3
movd mm3, dword ptr ds:[unk_8dec98]
psubd mm2, mm0
psubd mm4, mm3
movd mm3, dword ptr ds:[unk_8dec28]
movq mm0, mm2
pfadd mm2, mm3
pfsub mm0, mm3
movd mm7, dword ptr ds:[unk_8dec9c]
pfrcp mm3, mm2
pfrcpit1 mm2, mm3
pi2fd mm4, mm4
pfrcpit2 mm2, mm3
pfmul mm0, mm2
movq mm2, mm0
pfmul mm0, mm0
movq mm3, mm0
pfmul mm0, mm7
movd mm7, dword ptr ds:[unk_8deca8]
pfmul mm2, mm7
movd mm7, dword ptr ds:[unk_8deca0]
pfadd mm0, mm7
movd mm7, dword ptr ds:[unk_8deca4]
pfmul mm0, mm3
pfmul mm3, mm2
pfadd mm0, mm7
movd mm7, dword ptr ds:[unk_8decac]
pfmul mm3, mm0
movq mm0, mm5
pfadd mm2, mm3
pand mm5, mm7
pfadd mm2, mm4
pandn mm0, mm2
pfmul mm0, mm1
por mm0, mm5
pf2id mm4, mm0
movq mm5, mm0
pi2fd mm1, mm4
movd mm3, dword ptr ds:[unk_8decb0]
pfsub mm0, mm1
movq mm1, mm0
pfmul mm0, mm0
movd mm7, dword ptr ds:[unk_8decb4]
movq mm2, mm0
pfadd mm0, mm3
movq mm3, mm2
pfmul mm2, mm7
movd mm7, dword ptr ds:[unk_8decbc]
pfmul mm0, mm3
movd mm3, dword ptr ds:[unk_8decb8]
pfadd mm2, mm7
movd mm7, dword ptr ds:[unk_8dec30]
pfadd mm0, mm3
pfmul mm2, mm1
pfsub mm0, mm2
pfmul mm2, mm7
pfrcp mm1, mm0
movd mm7, dword ptr ds:[unk_8dec28]
pfrcpit1 mm0, mm1
pslld mm4, 017h
pfrcpit2 mm0, mm1
movd mm3, dword ptr ds:[unk_8decc0]
pfmul mm2, mm0
movd mm1, dword ptr ds:[unk_8decc4]
pfadd mm2, mm7
movq mm0, mm5
pfcmpge mm5, mm3
pfcmpge mm0, mm1
movd mm1, dword ptr ds:[unk_8decc8]
paddd mm4, mm2
pand mm1, mm0
pand mm5, mm4
pandn mm0, mm5
por mm0, mm1
pxor mm0, mm6
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
