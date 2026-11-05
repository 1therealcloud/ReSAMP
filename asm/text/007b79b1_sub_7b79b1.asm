.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b79b1
.text segment byte public use32 'CODE'
sub_7b79b1:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
db 0Fh,029h,044h,024h,00h ; movaps xmmword ptr [esp], xmm0
rsqrtss xmm0, xmm0
db 0F3h,0Fh,011h,044h,024h,00h ; movss dword ptr [esp], xmm0
db 0Fh,028h,044h,024h,00h ; movaps xmm0, xmmword ptr [esp]
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
mov esp, ebp
pop ebp
ret 8
.text ends
end
