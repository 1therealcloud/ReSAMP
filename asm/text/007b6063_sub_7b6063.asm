.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6063
.text segment byte public use32 'CODE'
sub_7b6063:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
db 0Fh,028h,01h ; movaps xmm0, xmmword ptr [ecx]
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
ret 4
.text ends
end
