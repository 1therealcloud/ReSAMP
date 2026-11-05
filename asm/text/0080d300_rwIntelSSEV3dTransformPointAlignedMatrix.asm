.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwIntelSSEV3dTransformPointAlignedMatrix
.text segment byte public use32 'CODE'
__rwIntelSSEV3dTransformPointAlignedMatrix:
mov eax, dword ptr [esp + 0Ch]
db 0Fh,028h,018h ; movaps xmm3, xmmword ptr [eax]
db 0Fh,028h,060h,010h ; movaps xmm4, xmmword ptr [eax + 0x10]
db 0Fh,028h,068h,020h ; movaps xmm5, xmmword ptr [eax + 0x20]
db 0Fh,028h,070h,030h ; movaps xmm6, xmmword ptr [eax + 0x30]
shufps xmm3, xmm3, 0A4h
mov eax, dword ptr [esp + 8]
shufps xmm4, xmm4, 0A4h
shufps xmm5, xmm5, 0A4h
shufps xmm6, xmm6, 0A4h
movss xmm0, dword ptr [eax]
movss xmm1, dword ptr [eax + 4]
movss xmm2, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm0, xmm6
addps xmm2, xmm1
mov eax, dword ptr [esp + 4]
addps xmm2, xmm0
movhlps xmm0, xmm2
movlps qword ptr [eax], xmm2
movss dword ptr [eax + 8], xmm0
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
