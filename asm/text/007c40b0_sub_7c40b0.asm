.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8debb8:byte
public sub_7c40b0
public loc_7c4100
.text segment byte public use32 'CODE'
sub_7c40b0:
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
movd eax, mm1
cmp eax, 0
je short loc_7c4100
movq mm2, mm0
movq mm3, mm1
pfrcp mm0, mm1
pfrcpit1 mm1, mm0
pfrcpit2 mm1, mm0
pfmul mm2, mm1
pf2id mm1, mm2
pi2fd mm1, mm1
pfsub mm2, mm1
movq mm0, mm3
pfmul mm0, mm2
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7c4100:
movq mm0, qword ptr ds:[unk_8debb8]
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
.text ends
end
