.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b5220
.text segment byte public use32 'CODE'
sub_7b5220:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,08h ; movaps xmm1, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
rcpps xmm0, xmm1
movaps xmm2, xmm0
mulps xmm2, xmm1
movaps xmm1, xmm0
mulps xmm2, xmm0
addps xmm1, xmm0
subps xmm1, xmm2
and esp, 0FFFFFFF0h
db 0Fh,029h,08h ; movaps xmmword ptr [eax], xmm1
mov esp, ebp
pop ebp
ret 8
.text ends
end
