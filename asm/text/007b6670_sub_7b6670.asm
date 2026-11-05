.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de120:byte
extern unk_8de130:byte
extern unk_8de140:byte
extern unk_8de150:byte
extern unk_8de160:byte
extern unk_8de170:byte
public sub_7b6670
.text segment byte public use32 'CODE'
sub_7b6670:
sub esp, 01Ch
pxor mm7, mm7
movq mm6, qword ptr ds:[unk_8de140]
movq mm2, qword ptr ds:[unk_8de150]
pand mm6, mm0
movq mm3, mm6
pand mm2, mm0
pand mm0, qword ptr ds:[unk_8de130]
pcmpeqw mm3, mm7
pandn mm3, qword ptr ds:[unk_8de120]
por mm2, mm3
movq mm3, mm7
pmaxsw mm6, qword ptr ds:[unk_8de160]
movq mm4, qword ptr ds:[unk_8de170]
movq mm3, mm6
punpcklwd mm6, mm7
punpckhwd mm3, mm7
movq mm5, mm7
punpcklwd mm5, mm0
punpckhwd mm7, mm0
paddd mm6, mm4
paddd mm3, mm4
pslld mm6, 0Dh
pslld mm3, 0Dh
por mm6, mm5
por mm3, mm7
movq qword ptr [esp], mm6
movq qword ptr [esp + 8], mm3
movlps xmm1, qword ptr [esp]
movhps xmm1, qword ptr [esp + 8]
pxor mm3, mm3
movq mm7, mm2
punpcklwd mm2, mm3
punpckhwd mm7, mm3
cvtpi2ps xmm0, mm2
cvtpi2ps xmm2, mm7
movlhps xmm0, xmm2
mulps xmm0, xmm1
movq mm0, mm1
movq mm7, mm3
movq mm6, qword ptr ds:[unk_8de140]
movq mm2, qword ptr ds:[unk_8de150]
pand mm6, mm0
movq mm3, mm6
pand mm2, mm0
pand mm0, qword ptr ds:[unk_8de130]
pcmpeqw mm3, mm7
pandn mm3, qword ptr ds:[unk_8de120]
por mm2, mm3
movq mm3, mm7
pmaxsw mm6, qword ptr ds:[unk_8de160]
movq mm4, qword ptr ds:[unk_8de170]
movq mm3, mm6
punpcklwd mm6, mm7
punpckhwd mm3, mm7
movq mm5, mm7
punpcklwd mm5, mm0
punpckhwd mm7, mm0
paddd mm6, mm4
paddd mm3, mm4
pslld mm6, 0Dh
pslld mm3, 0Dh
por mm6, mm5
por mm3, mm7
movq qword ptr [esp], mm6
movq qword ptr [esp + 8], mm3
movlps xmm1, qword ptr [esp]
movhps xmm1, qword ptr [esp + 8]
pxor mm3, mm3
movq mm7, mm2
punpcklwd mm2, mm3
punpckhwd mm7, mm3
cvtpi2ps xmm3, mm2
cvtpi2ps xmm2, mm7
movlhps xmm3, xmm2
mulps xmm3, xmm1
add esp, 01Ch
emms
ret
.text ends
end
