.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87af00:byte
public sub_782940
.text segment byte public use32 'CODE'
sub_782940:
push ebp
mov ebp, esp
mov edx, dword ptr [ebp + 8]
mov eax, ecx
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [ebp + 010h]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [ebp + 014h]
mov dword ptr [eax + 01Ch], edx
mov edx, dword ptr [ebp + 018h]
mov dword ptr [eax + 020h], edx
mov edx, dword ptr [ebp + 01Ch]
mov dword ptr [eax + 024h], edx
mov edx, dword ptr [ebp + 020h]
mov dword ptr [eax + 028h], edx
mov edx, dword ptr [ebp + 024h]
mov dword ptr [eax + 02Ch], edx
mov edx, dword ptr [ebp + 028h]
xor ecx, ecx
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [ebp + 02Ch]
mov dword ptr [eax + 4], 9
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax], offset unk_87af00
mov dword ptr [eax + 034h], edx
mov dword ptr [eax + 038h], ecx
mov dword ptr [eax + 03Ch], ecx
pop ebp
ret 028h
.text ends
end
