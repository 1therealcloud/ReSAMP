.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f407:near
public sub_7809c0
.text segment byte public use32 'CODE'
sub_7809c0:
push ebp
mov ebp, esp
sub esp, 014h
mov ecx, dword ptr [ebp + 8]
push 4
pop eax
push dword ptr [ebp + 014h]
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 8], eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 010h]
mov dword ptr [ebp - 014h], 2
push dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 010h], 3
mov dword ptr [ebp - 4], 1
call near ptr sub_77f407
leave
ret 010h
.text ends
end
