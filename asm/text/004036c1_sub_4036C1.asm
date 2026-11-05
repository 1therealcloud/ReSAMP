.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4036C1
public loc_4036d8
.text segment byte public use32 'CODE'
_sub_4036C1:
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea ebp, [eax + 060h]
mov dword ptr [esp + 014h], 0Ch
loc_4036d8:
mov ebx, dword ptr [edi + 4]
mov edx, dword ptr [edi]
mov ecx, dword ptr [ebp + 4]
mov esi, ebx
shr esi, 7
sub edx, ecx
and esi, 01Fh
mov ecx, 020h
mov eax, edx
sub ecx, esi
sub ebp, 8
shl eax, cl
mov ecx, esi
shr edx, cl
or eax, edx
xor eax, ebx
mov dword ptr [edi], eax
mov ecx, dword ptr [ebp + 8]
mov edx, eax
shr edx, 4
lea esi, [ebx + ecx*1]
and edx, 01Fh
mov ecx, 020h
mov ebx, esi
sub ecx, edx
shl ebx, cl
mov ecx, edx
shr esi, cl
or ebx, esi
xor ebx, eax
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [edi + 4], ebx
mov dword ptr [esp + 014h], eax
jne short loc_4036d8
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [edi]
mov ecx, ebx
mov edx, dword ptr [eax + 4]
sub esi, edx
mov dword ptr [edi], esi
mov eax, dword ptr [eax]
sub ecx, eax
mov dword ptr [edi + 4], ecx
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
