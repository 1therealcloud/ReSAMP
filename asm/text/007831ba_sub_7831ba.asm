.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af40:byte
public sub_7831ba
.text segment byte public use32 'CODE'
sub_7831ba:
mov edx, ecx
and dword ptr [edx + 8], 0
and dword ptr [edx + 0Ch], 0
push esi
push edi
lea esi, [edx + 010h]
xor eax, eax
mov dword ptr [edx + 4], 0Dh
mov dword ptr [edx], offset unk_87af40
mov edi, esi
stosd
stosd
stosd
stosd
push 8
pop ecx
xor eax, eax
lea edi, [edx + 020h]
rep stosd
pop edi
mov dword ptr [esi], 3
mov eax, edx
pop esi
ret
.text ends
end
