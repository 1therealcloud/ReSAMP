.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_403638
public loc_403662
.text segment byte public use32 'CODE'
_sub_403638:
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax]
push edi
mov edi, dword ptr [esp + 014h]
lea ebp, [eax + 8]
mov dword ptr [esp + 014h], 0Ch
mov edx, dword ptr [edi + 4]
add edx, ecx
mov ecx, dword ptr [edi]
mov dword ptr [edi + 4], edx
mov edx, dword ptr [eax + 4]
add ecx, edx
mov dword ptr [edi], ecx
loc_403662:
mov ebx, dword ptr [edi]
mov ecx, dword ptr [edi + 4]
mov esi, ebx
mov edx, ebx
shr esi, 4
xor edx, ecx
and esi, 01Fh
mov ecx, 020h
mov eax, edx
sub ecx, esi
add ebp, 8
shr eax, cl
mov ecx, esi
shl edx, cl
mov ecx, 020h
or eax, edx
mov edx, dword ptr [ebp - 8]
sub eax, edx
mov edx, eax
mov dword ptr [edi + 4], eax
shr edx, 7
and edx, 01Fh
xor eax, ebx
sub ecx, edx
mov esi, eax
shr esi, cl
mov ecx, edx
mov edx, dword ptr [ebp - 4]
shl eax, cl
or esi, eax
mov eax, dword ptr [esp + 014h]
add esi, edx
dec eax
mov dword ptr [edi], esi
mov dword ptr [esp + 014h], eax
jne short loc_403662
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
