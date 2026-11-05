.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8deb80:byte
extern unk_8deb88:byte
extern unk_8deba8:byte
extern unk_8debb0:byte
extern unk_8debc8:byte
public sub_7c3fe5
.text segment byte public use32 'CODE'
sub_7c3fe5:
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
movq mm2, qword ptr ds:[unk_8debb0]
movq mm1, mm0
movq mm3, qword ptr ds:[unk_8deba8]
pand mm0, mm2
movq mm2, qword ptr ds:[unk_8deb80]
pand mm1, mm3
movq mm3, qword ptr ds:[unk_8deb88]
por mm0, mm2
movq mm2, qword ptr ds:[unk_8debc8]
psrld mm1, 017h
pfmul mm0, mm3
psubd mm1, mm2
punpckldq mm0, mm1
ret
mov edi, edi
.text ends
end
