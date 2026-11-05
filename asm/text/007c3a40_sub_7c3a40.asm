.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dec18:byte
extern unk_8dec1c:byte
extern unk_8dec48:byte
extern unk_8dec4c:byte
extern unk_8dec50:byte
extern unk_8dec54:byte
extern unk_8dec58:byte
extern unk_8dec5c:byte
extern unk_8dec78:byte
public sub_7c3a40
.text segment byte public use32 'CODE'
sub_7c3a40:
movd mm7, dword ptr ds:[unk_8dec18]
movd mm6, dword ptr ds:[unk_8dec18]
movd mm5, dword ptr ds:[unk_8dec1c]
pand mm7, mm0
pand mm6, mm1
psrld mm7, 1
por mm7, mm6
pand mm1, mm5
pand mm0, mm5
movq mm6, mm1
movq mm2, mm0
pcmpgtd mm6, mm0
pfmax mm0, mm1
pslld mm6, 01Fh
pfmin mm1, mm2
pfrcp mm2, mm0
movd mm5, dword ptr ds:[unk_8dec58]
pfrcpit1 mm0, mm2
movd mm4, dword ptr ds:[unk_8dec5c]
pfrcpit2 mm0, mm2
movd mm3, dword ptr ds:[unk_8dec50]
pfmul mm0, mm1
movq mm1, mm0
pfmul mm0, mm0
pfadd mm3, mm0
pfmul mm4, mm0
movd mm2, dword ptr ds:[unk_8dec4c]
pfmul mm3, mm0
pfadd mm4, mm5
movd mm5, dword ptr ds:[unk_8dec54]
pfadd mm3, mm2
pfmul mm4, mm0
movd mm2, dword ptr ds:[unk_8dec48]
pfmul mm3, mm0
pfadd mm4, mm5
pfadd mm3, mm2
pfmul mm0, mm4
movq mm4, mm7
pfmul mm0, mm1
pfrcp mm5, mm3
pslld mm7, 1
pfrcpit1 mm3, mm5
pfrcpit2 mm3, mm5
movq mm5, mm7
pxor mm7, mm6
pfmul mm0, mm3
movd mm3, dword ptr ds:[unk_8dec78]
pxor mm5, mm3
psrad mm6, 01Fh
pfadd mm0, mm1
pandn mm6, mm5
movd mm1, dword ptr ds:[unk_8dec18]
pfsub mm6, mm3
por mm0, mm7
pand mm1, mm4
pfadd mm0, mm6
por mm0, mm1
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
.text ends
end
