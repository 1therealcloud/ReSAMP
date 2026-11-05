.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8deb98:byte
extern unk_8debe0:byte
extern unk_8debe8:byte
extern unk_8debf0:byte
extern unk_8debf8:byte
extern unk_8dec00:byte
extern unk_8dec08:byte
extern unk_8dec1c:byte
extern unk_8decd0:byte
public sub_7c4320
public loc_7c43a0
public loc_7c4414
.text segment byte public use32 'CODE'
sub_7c4320:
movd eax, mm0
movd mm3, dword ptr ds:[unk_8dec1c]
mov ebx, eax
mov edx, eax
pand mm0, mm3
and ebx, 080000000h
shr edx, 01Fh
xor eax, ebx
movd mm2, dword ptr ds:[unk_8decd0]
movq mm1, mm0
pfmul mm0, mm2
movq mm3, qword ptr ds:[unk_8debe0]
pf2id mm0, mm0
movq mm7, qword ptr ds:[unk_8debe8]
movd ecx, mm0
pi2fd mm0, mm0
mov esi, ecx
movq mm6, qword ptr ds:[unk_8debf8]
punpckldq mm0, mm0
movq mm5, qword ptr ds:[unk_8deb98]
pfmul mm0, mm3
movq mm3, qword ptr ds:[unk_8debf0]
pfadd mm1, mm0
shr esi, 2
punpckhdq mm0, mm0
xor edx, esi
pfadd mm1, mm0
test ecx, 1
punpckldq mm1, mm1
je short loc_7c43a0
pfsubr mm1, mm3
loc_7c43a0:
movq mm2, mm5
shl edx, 01Fh
punpckldq mm2, mm1
pfmul mm1, mm1
mov esi, ecx
movq mm4, qword ptr ds:[unk_8dec00]
shr esi, 1
pfmul mm7, mm1
xor ecx, esi
pfmul mm6, mm1
shl esi, 01Fh
pfadd mm7, mm5
xor ebx, esi
pfmul mm4, mm1
pfmul mm7, mm6
movq mm6, qword ptr ds:[unk_8dec08]
pfadd mm7, mm5
pfmul mm6, mm1
pfmul mm4, mm7
movd mm0, edx
pfadd mm4, mm5
punpckldq mm6, mm5
psrlq mm5, 020h
pfmul mm4, mm6
punpckldq mm0, mm0
movd mm1, ebx
pfadd mm4, mm5
test ecx, 1
pfmul mm4, mm2
je short loc_7c4414
punpckldq mm5, mm4
punpckhdq mm4, mm5
loc_7c4414:
pxor mm4, mm1
pxor mm0, mm4
movq mm1, mm0
pfrcp mm2, mm0
punpckhdq mm1, mm1
pfrcpit1 mm0, mm2
pfrcpit2 mm0, mm2
pfmul mm0, mm1
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
.text ends
end
