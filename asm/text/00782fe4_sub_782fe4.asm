.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af30:byte
public sub_782fe4
.text segment byte public use32 'CODE'
sub_782fe4:
mov edx, ecx
xor eax, eax
push edi
push 8
pop ecx
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], eax
mov dword ptr [edx + 010h], eax
mov dword ptr [edx + 014h], eax
mov dword ptr [edx + 018h], eax
mov dword ptr [edx + 01Ch], eax
mov dword ptr [edx + 020h], eax
mov dword ptr [edx + 024h], eax
lea edi, [edx + 030h]
mov dword ptr [edx + 4], 0Ch
mov dword ptr [edx], offset unk_87af30
mov dword ptr [edx + 028h], 1
rep stosd
mov eax, edx
pop edi
ret
.text ends
end
