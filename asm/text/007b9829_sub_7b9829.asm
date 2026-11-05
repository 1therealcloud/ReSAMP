.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c3737:near
extern unk_882890:byte
extern unk_8828a0:byte
extern unk_8828b0:byte
extern unk_8828c0:byte
public sub_7b9829
.text segment byte public use32 'CODE'
sub_7b9829:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 030h
mov eax, offset unk_8828c0
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
mov eax, offset unk_8828b0
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,029h,044h,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm0
mov dword ptr [esp + 0Ch], eax
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
call near ptr sub_7c3737
mov eax, dword ptr [ebp + 8]
movaps xmm1, xmm0
shufps xmm1, xmm0, 050h
movaps xmm0, xmm1
db 0Fh,054h,044h,024h,010h ; andps xmm0, xmmword ptr [esp + 0x10]
movaps xmm1, xmm0
db 0Fh,057h,04Ch,024h,020h ; xorps xmm1, xmmword ptr [esp + 0x20]
db 0Fh,011h,08h ; movups xmmword ptr [eax], xmm1
mov ecx, offset unk_8828a0
db 0Fh,028h,09h ; movaps xmm1, xmmword ptr [ecx]
lea ecx, [eax + 010h]
db 0Fh,011h,09h ; movups xmmword ptr [ecx], xmm1
mov ecx, offset unk_882890
db 0Fh,028h,09h ; movaps xmm1, xmmword ptr [ecx]
lea ecx, [eax + 020h]
movaps xmm2, xmm0
shufps xmm2, xmm0, 046h
db 0Fh,011h,011h ; movups xmmword ptr [ecx], xmm2
lea ecx, [eax + 030h]
db 0Fh,011h,09h ; movups xmmword ptr [ecx], xmm1
mov esp, ebp
pop ebp
ret 8
.text ends
end
