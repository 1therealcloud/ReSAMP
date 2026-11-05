.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwIntelSSEV3dTransformPoints
public loc_80d093
public loc_80d0a2
public loc_80d0b8
.text segment byte public use32 'CODE'
__rwIntelSSEV3dTransformPoints:
push ebp
mov ebp, esp
push esi
push edi
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 010h]
test eax, 0Fh
je short loc_80d093
db 0Fh,010h,018h ; movups xmm3, xmmword ptr [eax]
db 0Fh,010h,060h,010h ; movups xmm4, xmmword ptr [eax + 0x10]
db 0Fh,010h,068h,020h ; movups xmm5, xmmword ptr [eax + 0x20]
db 0Fh,010h,070h,030h ; movups xmm6, xmmword ptr [eax + 0x30]
jmp short loc_80d0a2
loc_80d093:
db 0Fh,028h,018h ; movaps xmm3, xmmword ptr [eax]
db 0Fh,028h,060h,010h ; movaps xmm4, xmmword ptr [eax + 0x10]
db 0Fh,028h,068h,020h ; movaps xmm5, xmmword ptr [eax + 0x20]
db 0Fh,028h,070h,030h ; movaps xmm6, xmmword ptr [eax + 0x30]
loc_80d0a2:
shufps xmm3, xmm3, 0A4h
mov esi, dword ptr [ebp + 0Ch]
shufps xmm4, xmm4, 0A4h
mov edi, dword ptr [ebp + 8]
shufps xmm5, xmm5, 0A4h
shufps xmm6, xmm6, 0A4h
loc_80d0b8:
movss xmm0, dword ptr [esi]
movss xmm1, dword ptr [esi + 4]
movss xmm2, dword ptr [esi + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
add esi, 0Ch
addps xmm0, xmm6
addps xmm2, xmm1
add edi, 0Ch
addps xmm2, xmm0
dec ecx
movhlps xmm0, xmm2
movlps qword ptr [edi - 0Ch], xmm2
movss dword ptr [edi - 4], xmm0
jne short loc_80d0b8
mov eax, dword ptr [ebp + 8]
pop edi
pop esi
pop ebp
ret
.text ends
end
