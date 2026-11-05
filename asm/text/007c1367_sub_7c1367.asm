.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c1367
.text segment byte public use32 'CODE'
sub_7c1367:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
db 0Fh,028h,08h ; movaps xmm1, xmmword ptr [eax]
mulps xmm1, xmm0
and esp, 0FFFFFFF0h
movaps xmm0, xmm1
mov esp, ebp
pop ebp
ret 8
.text ends
end
