.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f407:near
public sub_780a75
.text segment byte public use32 'CODE'
sub_780a75:
push ebp
mov ebp, esp
sub esp, 014h
mov ecx, dword ptr [ebp + 8]
push 3
pop eax
push 4
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 010h], eax
pop eax
push dword ptr [ebp + 014h]
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 8], eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 010h]
mov dword ptr [ebp - 4], 1
push dword ptr [ebp + 0Ch]
call near ptr sub_77f407
leave
ret 010h
.text ends
end
