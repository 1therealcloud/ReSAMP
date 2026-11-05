.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dec18:byte
extern unk_8dec1c:byte
extern unk_8dec28:byte
extern unk_8dec48:byte
extern unk_8dec4c:byte
extern unk_8dec50:byte
extern unk_8dec54:byte
extern unk_8dec58:byte
extern unk_8dec5c:byte
extern unk_8dec74:byte
public sub_7c3980
.text segment byte public use32 'CODE'
sub_7c3980:
movd mm7, dword ptr ds:[unk_8dec18]
movd mm5, dword ptr ds:[unk_8dec1c]
pand mm7, mm0
movd mm6, dword ptr ds:[unk_8dec28]
pand mm0, mm5
pcmpgtd mm6, mm0
pfrcp mm2, mm0
movq mm1, mm0
pfrcpit1 mm0, mm2
movd mm3, dword ptr ds:[unk_8dec50]
pfrcpit2 mm0, mm2
movd mm4, dword ptr ds:[unk_8dec5c]
pfmin mm0, mm1
movq mm1, mm0
pfmul mm0, mm0
movd mm5, dword ptr ds:[unk_8dec58]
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
pfmul mm0, mm1
pfrcp mm5, mm3
movd mm4, dword ptr ds:[unk_8dec74]
pfrcpit1 mm3, mm5
pfrcpit2 mm3, mm5
pfmul mm0, mm3
pfadd mm0, mm1
pfsub mm4, mm0
pandn mm6, mm4
pfmax mm0, mm6
por mm0, mm7
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
.text ends
end
