.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f407:near
public sub_780984
.text segment byte public use32 'CODE'
sub_780984:
push ebp
mov ebp, esp
sub esp, 014h
push dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 8]
xor eax, eax
inc eax
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + 018h]
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 010h]
mov dword ptr [ebp - 010h], 3
push dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 8], 4
call near ptr sub_77f407
leave
ret 014h
.text ends
end
