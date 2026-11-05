.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f407:near
public sub_780803
.text segment byte public use32 'CODE'
sub_780803:
push ebp
mov ebp, esp
sub esp, 014h
mov ecx, dword ptr [ebp + 8]
and dword ptr [ebp - 014h], 0
xor eax, eax
inc eax
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 4], eax
lea eax, [ebp + 014h]
push eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
call near ptr sub_77f407
leave
ret 010h
.text ends
end
