.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77fa8f:near
public sub_780ae4
.text segment byte public use32 'CODE'
sub_780ae4:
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
mov eax, dword ptr [ebp + 018h]
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
call near ptr sub_77fa8f
leave
ret 014h
.text ends
end
