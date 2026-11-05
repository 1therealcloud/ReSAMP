.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dec20:byte
extern unk_8dec24:byte
extern unk_8dec28:byte
extern unk_8dec88:byte
extern unk_8dec8c:byte
extern unk_8dec90:byte
extern unk_8dec94:byte
extern unk_8dec98:byte
extern unk_8dec9c:byte
extern unk_8deca0:byte
extern unk_8deca4:byte
extern unk_8decac:byte
public sub_7c3d40
.text segment byte public use32 'CODE'
sub_7c3d40:
movd mm6, dword ptr ds:[unk_8dec20]
movq mm4, mm0
movd mm2, dword ptr ds:[unk_8dec24]
pand mm0, mm6
movd mm3, dword ptr ds:[unk_8dec28]
pand mm4, mm2
por mm0, mm3
movd mm3, dword ptr ds:[unk_8dec90]
psrld mm4, 017h
movq mm2, mm0
pxor mm5, mm5
movd mm6, dword ptr ds:[unk_8dec94]
pcmpgtd mm0, mm3
pcmpeqd mm5, mm4
psubd mm4, mm0
movd mm3, dword ptr ds:[unk_8dec98]
pand mm0, mm6
movd mm6, dword ptr ds:[unk_8dec28]
psubd mm2, mm0
psubd mm4, mm3
movq mm0, mm2
pfadd mm2, mm6
pfsub mm0, mm6
pi2fd mm4, mm4
movd mm7, dword ptr ds:[unk_8dec8c]
pfrcp mm6, mm2
movd mm3, dword ptr ds:[unk_8dec88]
pfrcpit1 mm2, mm6
pfmul mm7, mm4
pfmul mm3, mm4
movd mm4, dword ptr ds:[unk_8dec9c]
pfrcpit2 mm2, mm6
movd mm1, dword ptr ds:[unk_8deca0]
pfmul mm2, mm0
movq mm0, mm2
pfadd mm0, mm0
pfmul mm2, mm2
movq mm6, mm2
pfmul mm2, mm4
movd mm4, dword ptr ds:[unk_8deca4]
pfadd mm2, mm1
pfmul mm2, mm6
movd mm1, dword ptr ds:[unk_8decac]
pfmul mm6, mm0
pfadd mm2, mm4
pfmul mm2, mm6
pfadd mm2, mm0
movq mm0, mm5
pand mm5, mm1
pfadd mm2, mm7
pfadd mm2, mm3
pandn mm0, mm2
por mm0, mm5
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
.text ends
end
