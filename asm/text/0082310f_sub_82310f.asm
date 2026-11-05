.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __output:near
public sub_82310f
.text segment byte public use32 'CODE'
sub_82310f:
push ebp
mov ebp, esp
sub esp, 020h
push dword ptr [ebp + 0Ch]
and dword ptr [ebp - 018h], 0
push dword ptr [ebp + 8]
and dword ptr [ebp - 020h], 0
lea eax, [ebp - 020h]
push eax
mov dword ptr [ebp - 01Ch], 07FFFFFFFh
mov dword ptr [ebp - 014h], 042h
call near ptr __output
add esp, 0Ch
leave
ret
.text ends
end
