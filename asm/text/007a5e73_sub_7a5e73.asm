.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b32c6:near
public sub_7a5e73
.text segment byte public use32 'CODE'
sub_7a5e73:
push edi
mov edx, ecx
push 8
pop ecx
xor eax, eax
lea edi, [edx + 010Ch]
rep stosd
lea edi, [edx + 012Ch]
stosd
stosd
pop edi
mov ecx, edx
jmp near ptr sub_7b32c6
.text ends
end
