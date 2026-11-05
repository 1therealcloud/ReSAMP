.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b526e
.text segment byte public use32 'CODE'
sub_7b526e:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,08h ; movaps xmm1, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
unpckhps xmm1, xmm0
and esp, 0FFFFFFF0h
db 0Fh,029h,08h ; movaps xmmword ptr [eax], xmm1
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
