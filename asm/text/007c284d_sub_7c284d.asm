.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c30:byte
public sub_7c284d
public loc_7c28c8
.text segment byte public use32 'CODE'
sub_7c284d:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 010h]
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
mov ecx, dword ptr [esp + 0Ch]
movq mm4, qword ptr [edx]
movd mm5, dword ptr [edx + 8]
movq mm3, mm1
movq mm2, mm0
movq mm6, qword ptr [ecx]
pfmul mm2, mm4
pfmul mm3, mm5
movd mm7, dword ptr [ecx + 8]
movq mm4, mm0
pfadd mm2, mm3
movq mm5, mm1
pfmul mm4, mm6
pfmul mm5, mm7
pfadd mm4, mm5
pxor mm3, mm3
pfsub mm4, mm2
db 0Fh,062h,03Dh ; punpckldq mm7, dword ptr [0x881c30]
dd offset unk_881c30
movq mm2, mm0
pfacc mm4, mm4
pfcmpeq mm3, mm4
movd eax, mm3
test eax, eax
pfrcp mm5, mm4
mov eax, dword ptr [esp + 4]
movq mm3, mm1
pfmul mm2, mm6
je short loc_7c28c8
xor eax, eax
femms
ret 010h
loc_7c28c8:
pfmul mm3, mm7
pfrcpit1 mm4, mm5
pfadd mm2, mm3
movq mm3, qword ptr [edx]
pfrcpit2 mm4, mm5
pfacc mm2, mm2
movd mm5, dword ptr [edx + 8]
pfsub mm3, mm6
pfmul mm2, mm4
pfsub mm5, mm7
pfmul mm3, mm2
pfmul mm5, mm2
pfadd mm3, mm6
pfadd mm5, mm7
movq qword ptr [eax], mm3
movd dword ptr [eax + 8], mm5
femms
ret 010h
.text ends
end
