.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6072
.text segment byte public use32 'CODE'
sub_7b6072:
push ebp
mov ebp, esp
mov eax, ecx
mov ecx, dword ptr [ebp + 8]
db 0Fh,028h,01h ; movaps xmm0, xmmword ptr [ecx]
db 0Fh,028h,08h ; movaps xmm1, xmmword ptr [eax]
addps xmm1, xmm0
and esp, 0FFFFFFF0h
db 0Fh,029h,08h ; movaps xmmword ptr [eax], xmm1
mov esp, ebp
pop ebp
ret 4
.text ends
end
