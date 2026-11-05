.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b608f
.text segment byte public use32 'CODE'
sub_7b608f:
push ebp
mov ebp, esp
mov eax, ecx
mov ecx, dword ptr [ebp + 8]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
cvtsi2ss xmm0, ecx
and esp, 0FFFFFFF0h
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
mov esp, ebp
pop ebp
ret 4
.text ends
end
