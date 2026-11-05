.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dec18:byte
extern unk_8dec1c:byte
extern unk_8dec28:byte
extern unk_8dec2c:byte
extern unk_8dec34:byte
extern unk_8dec60:byte
extern unk_8dec64:byte
extern unk_8dec68:byte
extern unk_8dec6c:byte
extern unk_8dec70:byte
extern unk_8dec74:byte
public sub_7c3c40
.text segment byte public use32 'CODE'
sub_7c3c40:
movd mm6, dword ptr ds:[unk_8dec18]
movd mm7, dword ptr ds:[unk_8dec1c]
movd mm4, dword ptr ds:[unk_8dec2c]
pand mm6, mm0
movd mm5, dword ptr ds:[unk_8dec28]
pand mm0, mm7
movq mm3, mm0
pcmpgtd mm3, mm5
movq mm5, mm0
pfmul mm0, mm4
movd mm2, dword ptr ds:[unk_8dec60]
pfsubr mm0, mm4
pfrsqrt mm7, mm0
movq mm1, mm7
pfmul mm7, mm7
pcmpgtd mm2, mm5
pfrsqit1 mm7, mm0
movd mm4, dword ptr ds:[unk_8dec70]
pfrcpit2 mm7, mm1
pfmul mm7, mm0
movq mm0, mm2
pand mm5, mm2
pandn mm0, mm7
movd mm7, dword ptr ds:[unk_8dec68]
por mm0, mm5
movq mm1, mm0
pfmul mm0, mm0
movd mm5, dword ptr ds:[unk_8dec64]
pfmul mm7, mm0
pfadd mm4, mm0
pfadd mm7, mm5
movd mm5, dword ptr ds:[unk_8dec6c]
pfmul mm7, mm0
pfmul mm0, mm4
pfadd mm0, mm5
pfmul mm7, mm1
pfrcp mm4, mm0
pfrcpit1 mm0, mm4
pfrcpit2 mm0, mm4
movd mm4, dword ptr ds:[unk_8dec74]
pfmul mm7, mm0
movd mm0, dword ptr ds:[unk_8dec34]
pfadd mm1, mm7
movq mm5, mm1
pfadd mm1, mm1
pfsubr mm1, mm4
pand mm5, mm2
pandn mm2, mm1
pand mm0, mm3
por mm2, mm5
por mm2, mm6
pandn mm3, mm2
por mm0, mm3
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
.text ends
end
