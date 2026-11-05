.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6102
.text segment byte public use32 'CODE'
sub_7b6102:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
and esp, 0FFFFFFF0h
cvttss2si eax, xmm0
mov esp, ebp
pop ebp
ret 4
.text ends
end
