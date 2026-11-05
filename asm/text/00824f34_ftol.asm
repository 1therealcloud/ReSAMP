.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __ftol
.text segment byte public use32 'CODE'
__ftol:
push ebp
mov ebp, esp
add esp, -0Ch
wait
fnstcw word ptr [ebp - 2]
wait
mov ax, word ptr [ebp - 2]
or ah, 0Ch
mov word ptr [ebp - 4], ax
fldcw word ptr [ebp - 4]
fistp qword ptr [ebp - 0Ch]
fldcw word ptr [ebp - 2]
mov eax, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 8]
leave
ret
.text ends
end
