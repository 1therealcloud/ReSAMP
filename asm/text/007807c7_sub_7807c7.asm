.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f407:near
public sub_7807c7
.text segment byte public use32 'CODE'
sub_7807c7:
push ebp
mov ebp, esp
sub esp, 014h
push dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 018h]
and dword ptr [ebp - 010h], 0
xor eax, eax
inc eax
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 010h]
shr ecx, 2
push dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ebp - 014h], 5
call near ptr sub_77f407
leave
ret 014h
.text ends
end
