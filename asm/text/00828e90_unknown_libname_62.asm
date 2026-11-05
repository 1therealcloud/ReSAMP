.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_62
.text segment byte public use32 'CODE'
unknown_libname_62:
push ebp
mov ebp, esp
add esp, -020h
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [ebp + 018h]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp + 01Ch]
mov dword ptr [ebp - 0Ch], eax
db 0EBh,09h ; jmp 0x828eb0
.text ends
end
