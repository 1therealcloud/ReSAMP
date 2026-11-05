.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8deba8:byte
extern unk_8debb0:byte
extern unk_8debb8:byte
extern unk_8debc0:byte
public sub_7c4040
public loc_7c4080
public loc_7c409c
.text segment byte public use32 'CODE'
sub_7c4040:
movq mm2, mm0
pand mm0, qword ptr ds:[unk_8debb8]
psrld mm0, 017h
paddd mm0, mm1
movd eax, mm0
pand mm2, qword ptr ds:[unk_8debb0]
mov edx, eax
and eax, 0FFFFFF00h
jne short loc_7c4080
pslld mm0, 017h
paddd mm0, mm2
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_7c4080:
and edx, 080000000h
pxor mm0, mm0
jne short loc_7c409c
movq mm0, mm2
pand mm0, qword ptr ds:[unk_8debc0]
por mm0, qword ptr ds:[unk_8deba8]
loc_7c409c:
nop
ret
mov edi, edi
.text ends
end
