.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b518c
.text segment byte public use32 'CODE'
sub_7b518c:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, ecx
mov ecx, dword ptr [ebp + 8]
mov ecx, dword ptr [ecx]
mov dword ptr [esp + 0Ch], ecx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
mov esp, ebp
pop ebp
ret 4
.text ends
end
