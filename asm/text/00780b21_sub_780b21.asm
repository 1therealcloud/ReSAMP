.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ad58:byte
public sub_780b21
.text segment byte public use32 'CODE'
sub_780b21:
mov edx, ecx
and dword ptr [edx + 0Ch], 0
and dword ptr [edx + 8], 0
push edi
push 0Bh
pop ecx
xor eax, eax
lea edi, [edx + 010h]
mov dword ptr [edx], offset unk_87ad58
mov dword ptr [edx + 4], 1
rep stosd
mov eax, edx
pop edi
ret
.text ends
end
