.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b693a
public loc_7b698f
public loc_7b69f1
.text segment byte public use32 'CODE'
sub_7b693a:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 010h]
test al, 0Fh
db 0Fh,010h,01h ; movups xmm0, xmmword ptr [ecx]
movaps xmm1, xmm0
shufps xmm1, xmm0, 0FFh
jne short loc_7b698f
lea ecx, [eax + 030h]
db 0Fh,028h,011h ; movaps xmm2, xmmword ptr [ecx]
mulps xmm2, xmm1
lea ecx, [eax + 020h]
db 0Fh,028h,019h ; movaps xmm3, xmmword ptr [ecx]
movaps xmm1, xmm0
shufps xmm1, xmm0, 0AAh
mulps xmm3, xmm1
addps xmm3, xmm2
movaps xmm1, xmm0
shufps xmm1, xmm0, 055h
lea ecx, [eax + 010h]
db 0Fh,028h,011h ; movaps xmm2, xmmword ptr [ecx]
mulps xmm2, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 0
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
jmp short loc_7b69f1
loc_7b698f:
db 0Fh,028h,054h,024h,00h ; movaps xmm2, xmmword ptr [esp]
db 0Fh,028h,05Ch,024h,00h ; movaps xmm3, xmmword ptr [esp]
lea edx, [eax + 030h]
movlps xmm2, qword ptr [edx]
lea ecx, [eax + 038h]
movhps xmm2, qword ptr [ecx]
mulps xmm2, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 0AAh
lea edx, [eax + 020h]
movlps xmm3, qword ptr [edx]
lea ecx, [eax + 028h]
movhps xmm3, qword ptr [ecx]
mulps xmm3, xmm1
addps xmm3, xmm2
db 0Fh,028h,054h,024h,00h ; movaps xmm2, xmmword ptr [esp]
movaps xmm1, xmm0
shufps xmm1, xmm0, 055h
lea ecx, [eax + 018h]
lea edx, [eax + 010h]
movlps xmm2, qword ptr [edx]
movhps xmm2, qword ptr [ecx]
mulps xmm2, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 0
db 0Fh,028h,044h,024h,00h ; movaps xmm0, xmmword ptr [esp]
movlps xmm0, qword ptr [eax]
lea ecx, [eax + 8]
movhps xmm0, qword ptr [ecx]
loc_7b69f1:
mov eax, dword ptr [ebp + 8]
mulps xmm0, xmm1
addps xmm0, xmm2
addps xmm0, xmm3
db 0Fh,011h,00h ; movups xmmword ptr [eax], xmm0
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
