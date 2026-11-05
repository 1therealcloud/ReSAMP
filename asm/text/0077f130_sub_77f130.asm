.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_77f130
.text segment byte public use32 'CODE'
sub_77f130:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push 4
pop ecx
xor eax, eax
repe cmpsd
pop edi
sete al
pop esi
ret 8
.text ends
end
