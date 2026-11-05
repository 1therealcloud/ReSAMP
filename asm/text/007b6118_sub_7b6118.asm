.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6118
public loc_7b6155
public loc_7b6184
public loc_7b618a
public loc_7b6229
public loc_7b630b
public loc_7b6353
public loc_7b6382
public loc_7b63ae
public loc_7b63cb
public loc_7b63ce
public loc_7b6431
public loc_7b643d
public loc_7b64f1
public loc_7b655c
public loc_7b656e
public loc_7b65bc
public loc_7b65e4
public loc_7b6605
public loc_7b662b
public loc_7b6645
public loc_7b6667
.text segment byte public use32 'CODE'
sub_7b6118:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 04A4h
mov ecx, dword ptr [ebp + 02Ch]
mov eax, dword ptr [ebp + 010h]
push ebx
push esi
lea edx, [eax + ecx*1]
push edi
mov edi, dword ptr [ebp + 014h]
mov dword ptr [esp + 018h], edx
lea edx, [edi + ecx*1]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ebp + 01Ch]
mov esi, edx
sub esi, ecx
cmp dword ptr [ebp + 0Ch], 0
mov dword ptr [esp + 020h], esi
jne short loc_7b6155
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ebp + 0Ch], ecx
loc_7b6155:
mov ebx, dword ptr [ebp + 028h]
cmp ebx, 1
mov ecx, dword ptr [ebp + 018h]
jne near ptr loc_7b63ae
test ecx, ecx
jbe near ptr loc_7b6667
mov ebx, dword ptr [ebp + 024h]
lea esi, [edi + 8]
xorps xmm0, xmm0
db 0Fh,029h,044h,024h,050h ; movaps xmmword ptr [esp + 0x50], xmm0
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 01Ch], ecx
jmp short loc_7b618a
loc_7b6184:
mov eax, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
loc_7b618a:
mov ecx, dword ptr [eax]
mov esi, dword ptr [ebp + 030h]
cmp dword ptr [esi], 0
db 0Fh,028h,05Ch,024h,050h ; movaps xmm3, xmmword ptr [esp + 0x50]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [eax + 4]
movss xmm4, dword ptr [esp + 028h]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], ecx
movss xmm5, dword ptr [esp + 030h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [ebp + 020h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax]
movss xmm0, dword ptr [esp + 02Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,084h,024h,090h,00h,00h,00h ; movaps xmmword ptr [esp + 0x90], xmm0
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [eax + 4]
movss xmm0, dword ptr [esp + 038h]
mov eax, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
db 0Fh,029h,044h,024h,070h ; movaps xmmword ptr [esp + 0x70], xmm0
mov dword ptr [esp + 024h], ecx
movss xmm0, dword ptr [esp + 024h]
shufps xmm0, xmm0, 0
db 0Fh,029h,044h,024h,060h ; movaps xmmword ptr [esp + 0x60], xmm0
mov dword ptr [esp + 034h], eax
movss xmm0, dword ptr [esp + 034h]
shufps xmm0, xmm0, 0
db 0Fh,029h,084h,024h,080h,00h,00h,00h ; movaps xmmword ptr [esp + 0x80], xmm0
movaps xmm0, xmm3
shufps xmm4, xmm4, 0
shufps xmm5, xmm5, 0
db 0Fh,029h,084h,024h,0A0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xa0], xmm0
jl near ptr loc_7b630b
loc_7b6229:
mov eax, dword ptr [esi]
db 0Fh,028h,04Ch,024h,040h ; movaps xmm1, xmmword ptr [esp + 0x40]
mov dword ptr [esp + 03Ch], eax
movss xmm0, dword ptr [esp + 03Ch]
cvttss2si eax, xmm0
sar eax, 1
lea ecx, [eax + eax*1]
cvtsi2ss xmm1, ecx
mov ecx, dword ptr [ebp + 8]
db 0Fh,029h,04Ch,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm1
subss xmm0, dword ptr [esp + 040h]
movaps xmm1, xmm0
shufps xmm1, xmm0, 0
shl eax, 6
add ecx, eax
db 0Fh,028h,041h,030h ; movaps xmm0, xmmword ptr [ecx + 0x30]
db 0Fh,028h,051h,020h ; movaps xmm2, xmmword ptr [ecx + 0x20]
db 0Fh,059h,094h,024h,090h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0x90]
db 0Fh,028h,031h ; movaps xmm6, xmmword ptr [ecx]
addps xmm2, xmm0
db 0Fh,028h,041h,010h ; movaps xmm0, xmmword ptr [ecx + 0x10]
mov ecx, dword ptr [ebp + 0Ch]
mulps xmm0, xmm5
mulps xmm6, xmm4
addps xmm6, xmm0
movaps xmm0, xmm6
addps xmm0, xmm2
rcpps xmm2, xmm0
movaps xmm6, xmm2
mulps xmm6, xmm0
mulps xmm6, xmm2
movaps xmm7, xmm2
addps xmm7, xmm2
movaps xmm2, xmm7
db 0Fh,028h,07Ch,024h,070h ; movaps xmm7, xmmword ptr [esp + 0x70]
subps xmm2, xmm6
mulps xmm0, xmm1
movaps xmm6, xmm2
shufps xmm6, xmm2, 0FFh
db 0Fh,028h,094h,024h,080h,00h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x80]
mulps xmm0, xmm6
db 0Fh,028h,074h,024h,060h ; movaps xmm6, xmmword ptr [esp + 0x60]
addps xmm3, xmm0
add eax, ecx
db 0Fh,028h,040h,020h ; movaps xmm0, xmmword ptr [eax + 0x20]
mulps xmm2, xmm0
db 0Fh,028h,040h,010h ; movaps xmm0, xmmword ptr [eax + 0x10]
mulps xmm6, xmm0
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
mulps xmm7, xmm0
db 0Fh,028h,084h,024h,0A0h,00h,00h,00h ; movaps xmm0, xmmword ptr [esp + 0xa0]
addps xmm7, xmm6
addps xmm7, xmm2
add esi, 4
cmp dword ptr [esi], 0
mulps xmm7, xmm1
addps xmm0, xmm7
db 0Fh,029h,084h,024h,0A0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xa0], xmm0
jge near ptr loc_7b6229
mov edi, dword ptr [ebp + 014h]
mov dword ptr [ebp + 030h], esi
loc_7b630b:
cmp dword ptr [ebp + 034h], 0
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 020h]
movaps xmm1, xmm3
movhlps xmm1, xmm3
je short loc_7b6353
mov edi, dword ptr [esp + 014h]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp + 014h]
and ecx, 3
rep movsb
movlps qword ptr [eax], xmm3
mov eax, dword ptr [esp + 010h]
movss dword ptr [eax], xmm1
mov eax, dword ptr [ebx]
movlps qword ptr [eax], xmm0
movaps xmm1, xmm0
add eax, 8
movhlps xmm1, xmm0
movss dword ptr [eax], xmm1
jmp short loc_7b6382
loc_7b6353:
mov eax, dword ptr [esp + 010h]
movlps qword ptr [edi], xmm3
mov edi, dword ptr [esp + 014h]
movss dword ptr [eax], xmm1
mov eax, dword ptr [ebx]
movlps qword ptr [eax], xmm0
add eax, 8
movaps xmm1, xmm0
movhlps xmm1, xmm0
movss dword ptr [eax], xmm1
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_7b6382:
add dword ptr [ebx], edx
mov eax, dword ptr [ebp + 020h]
add dword ptr [esp + 014h], edx
add dword ptr [esp + 018h], edx
add dword ptr [ebp + 014h], edx
add dword ptr [esp + 010h], edx
add dword ptr [ebp + 010h], edx
add dword ptr [eax], edx
add dword ptr [ebp + 030h], 4
dec dword ptr [esp + 01Ch]
jne near ptr loc_7b6184
jmp near ptr loc_7b6667
loc_7b63ae:
test ecx, ecx
jbe near ptr loc_7b6667
add edi, 8
xorps xmm0, xmm0
db 0Fh,029h,044h,024h,050h ; movaps xmmword ptr [esp + 0x50], xmm0
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 01Ch], ecx
jmp short loc_7b63ce
loc_7b63cb:
mov ebx, dword ptr [ebp + 028h]
loc_7b63ce:
test ebx, ebx
mov ecx, dword ptr [eax]
db 0Fh,028h,05Ch,024h,050h ; movaps xmm3, xmmword ptr [esp + 0x50]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [eax + 4]
movss xmm4, dword ptr [esp + 03Ch]
mov dword ptr [esp + 034h], ecx
movss xmm5, dword ptr [esp + 034h]
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 024h], ecx
movss xmm0, dword ptr [esp + 024h]
shufps xmm0, xmm0, 0
shufps xmm4, xmm4, 0
shufps xmm5, xmm5, 0
db 0Fh,029h,044h,024h,070h ; movaps xmmword ptr [esp + 0x70], xmm0
jbe short loc_7b6431
mov ecx, ebx
shl ecx, 4
sub ecx, 0Dh
shr ecx, 2
lea esi, [esp + 0A0h]
lea edi, [esp + 0B0h]
db 0Fh,029h,09Ch,024h,0A0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xa0], xmm3
rep movsd
loc_7b6431:
mov edi, dword ptr [ebp + 030h]
cmp dword ptr [edi], 0
jl near ptr loc_7b656e
loc_7b643d:
mov eax, dword ptr [edi]
db 0Fh,028h,04Ch,024h,040h ; movaps xmm1, xmmword ptr [esp + 0x40]
mov dword ptr [esp + 038h], eax
movss xmm0, dword ptr [esp + 038h]
cvttss2si eax, xmm0
sar eax, 1
lea ecx, [eax + eax*1]
cvtsi2ss xmm1, ecx
mov ecx, dword ptr [ebp + 8]
db 0Fh,029h,04Ch,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm1
subss xmm0, dword ptr [esp + 040h]
movaps xmm2, xmm0
shufps xmm2, xmm0, 0
shl eax, 6
add ecx, eax
db 0Fh,028h,041h,030h ; movaps xmm0, xmmword ptr [ecx + 0x30]
db 0Fh,028h,049h,020h ; movaps xmm1, xmmword ptr [ecx + 0x20]
db 0Fh,059h,04Ch,024h,070h ; mulps xmm1, xmmword ptr [esp + 0x70]
db 0Fh,028h,031h ; movaps xmm6, xmmword ptr [ecx]
addps xmm1, xmm0
db 0Fh,028h,041h,010h ; movaps xmm0, xmmword ptr [ecx + 0x10]
mov ecx, dword ptr [ebp + 0Ch]
mulps xmm6, xmm4
mulps xmm0, xmm5
addps xmm6, xmm0
movaps xmm0, xmm6
addps xmm0, xmm1
rcpps xmm1, xmm0
movaps xmm6, xmm1
mulps xmm6, xmm0
mulps xmm6, xmm1
movaps xmm7, xmm1
addps xmm7, xmm1
movaps xmm1, xmm7
subps xmm1, xmm6
movaps xmm6, xmm1
shufps xmm6, xmm1, 0FFh
mulps xmm0, xmm2
add eax, ecx
xor esi, esi
test ebx, ebx
mulps xmm0, xmm6
addps xmm3, xmm0
jbe near ptr loc_7b655c
db 0Fh,028h,040h,020h ; movaps xmm0, xmmword ptr [eax + 0x20]
db 0Fh,028h,08h ; movaps xmm1, xmmword ptr [eax]
db 0Fh,029h,044h,024h,060h ; movaps xmmword ptr [esp + 0x60], xmm0
db 0Fh,028h,040h,010h ; movaps xmm0, xmmword ptr [eax + 0x10]
db 0Fh,029h,084h,024h,080h,00h,00h,00h ; movaps xmmword ptr [esp + 0x80], xmm0
lea ecx, [esp + 0A0h]
loc_7b64f1:
mov eax, dword ptr [ebp + 020h]
mov eax, dword ptr [eax + esi*4]
mov edi, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], edi
movss xmm0, dword ptr [esp + 02Ch]
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [eax]
shufps xmm0, xmm0, 0
db 0Fh,059h,044h,024h,060h ; mulps xmm0, xmmword ptr [esp + 0x60]
movaps xmm6, xmm0
mov dword ptr [esp + 030h], edi
movss xmm0, dword ptr [esp + 030h]
shufps xmm0, xmm0, 0
db 0Fh,059h,084h,024h,080h,00h,00h,00h ; mulps xmm0, xmmword ptr [esp + 0x80]
movaps xmm7, xmm0
mov dword ptr [esp + 028h], eax
movss xmm0, dword ptr [esp + 028h]
shufps xmm0, xmm0, 0
mulps xmm0, xmm1
addps xmm0, xmm7
addps xmm0, xmm6
db 0Fh,028h,031h ; movaps xmm6, xmmword ptr [ecx]
mulps xmm0, xmm2
addps xmm6, xmm0
db 0Fh,029h,031h ; movaps xmmword ptr [ecx], xmm6
inc esi
add ecx, 010h
cmp esi, ebx
jb short loc_7b64f1
mov edi, dword ptr [ebp + 030h]
loc_7b655c:
add edi, 4
cmp dword ptr [edi], 0
mov dword ptr [ebp + 030h], edi
jge near ptr loc_7b643d
mov eax, dword ptr [ebp + 010h]
loc_7b656e:
cmp dword ptr [ebp + 034h], 0
movaps xmm0, xmm3
movhlps xmm0, xmm3
je short loc_7b65e4
mov ecx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 014h]
mov ebx, ecx
shr ecx, 2
rep movsd
mov ecx, ebx
mov ebx, dword ptr [ebp + 028h]
and ecx, 3
test ebx, ebx
rep movsb
mov ecx, dword ptr [ebp + 014h]
movlps qword ptr [ecx], xmm3
mov ecx, dword ptr [esp + 010h]
movss dword ptr [ecx], xmm0
jbe near ptr loc_7b6645
mov eax, dword ptr [ebp + 024h]
mov edi, dword ptr [ebp + 020h]
lea esi, [esp + 0A0h]
sub edi, eax
loc_7b65bc:
mov ecx, dword ptr [eax]
db 0Fh,028h,06h ; movaps xmm0, xmmword ptr [esi]
movlps qword ptr [ecx], xmm0
add ecx, 8
movaps xmm1, xmm0
movhlps xmm1, xmm0
movss dword ptr [ecx], xmm1
add dword ptr [eax], edx
add dword ptr [edi + eax*1], edx
add esi, 010h
add eax, 4
dec ebx
jne short loc_7b65bc
mov eax, dword ptr [ebp + 010h]
jmp short loc_7b6645
loc_7b65e4:
test ebx, ebx
mov ecx, dword ptr [ebp + 014h]
movlps qword ptr [ecx], xmm3
mov ecx, dword ptr [esp + 010h]
movss dword ptr [ecx], xmm0
jbe short loc_7b662b
mov eax, dword ptr [ebp + 024h]
mov edi, dword ptr [ebp + 020h]
lea esi, [esp + 0A0h]
sub edi, eax
loc_7b6605:
mov ecx, dword ptr [eax]
db 0Fh,028h,06h ; movaps xmm0, xmmword ptr [esi]
movlps qword ptr [ecx], xmm0
add ecx, 8
movaps xmm1, xmm0
movhlps xmm1, xmm0
movss dword ptr [ecx], xmm1
add dword ptr [eax], edx
add dword ptr [eax + edi*1], edx
add esi, 010h
add eax, 4
dec ebx
jne short loc_7b6605
mov eax, dword ptr [ebp + 010h]
loc_7b662b:
mov ecx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 014h]
mov ebx, ecx
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
loc_7b6645:
add dword ptr [esp + 014h], edx
add dword ptr [esp + 018h], edx
add dword ptr [ebp + 014h], edx
add dword ptr [esp + 010h], edx
add dword ptr [ebp + 030h], 4
add eax, edx
dec dword ptr [esp + 01Ch]
mov dword ptr [ebp + 010h], eax
jne near ptr loc_7b63cb
loc_7b6667:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 030h
.text ends
end
