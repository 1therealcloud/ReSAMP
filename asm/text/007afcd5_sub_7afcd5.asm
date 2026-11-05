.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7afcd5
public loc_7afcfa
public loc_7afd07
public loc_7afd18
public loc_7afd29
public loc_7afd32
public loc_7afd44
public loc_7afd54
public loc_7afd5a
public loc_7afd66
public loc_7afd69
public loc_7afd7b
public loc_7afd86
public loc_7afda0
public loc_7afda8
.text segment byte public use32 'CODE'
sub_7afcd5:
push ebp
mov ebp, esp
sub esp, 024h
push ebx
push esi
mov ebx, ecx
mov ecx, dword ptr [ebp + 010h]
xor edx, edx
push edi
xor edi, edi
xor eax, eax
inc edx
test ecx, 010000h
mov dword ptr [ebp - 4], ebx
je short loc_7afcfa
mov dword ptr [ebp - 014h], edi
mov eax, edx
loc_7afcfa:
test ecx, 020000h
je short loc_7afd07
mov dword ptr [ebp + eax*4 - 014h], edx
inc eax
loc_7afd07:
test ecx, 040000h
je short loc_7afd18
mov dword ptr [ebp + eax*4 - 014h], 2
inc eax
loc_7afd18:
test ecx, 080000h
je short loc_7afd29
mov dword ptr [ebp + eax*4 - 014h], 3
inc eax
loc_7afd29:
mov ecx, dword ptr [ebp + 0Ch]
cmp ecx, eax
jbe short loc_7afd32
mov ecx, eax
loc_7afd32:
cmp ecx, edi
mov esi, dword ptr [ebp + 8]
jbe short loc_7afd69
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [esi]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 0Ch]
loc_7afd44:
mov ebx, dword ptr [esi + edi*4]
mov ebx, dword ptr [edx + ebx*4]
cmp eax, dword ptr [ebx + 0Ch]
jne short loc_7afd54
inc edi
cmp edi, ecx
jb short loc_7afd44
loc_7afd54:
cmp edi, ecx
jae short loc_7afd66
xor eax, eax
loc_7afd5a:
mov dword ptr [ebp + eax*4 - 024h], eax
inc eax
cmp eax, 4
jb short loc_7afd5a
jmp short loc_7afd7b
loc_7afd66:
mov ebx, dword ptr [ebp - 4]
loc_7afd69:
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [esi]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 0Ch]
lea edi, [ebp - 024h]
stosd
stosd
stosd
stosd
loc_7afd7b:
xor eax, eax
test ecx, ecx
jbe short loc_7afda0
lea edi, [ebp - 014h]
sub esi, edi
loc_7afd86:
mov ebx, dword ptr [ebp + eax*4 - 014h]
lea edi, [esi + eax*4]
mov edi, dword ptr [ebp + edi*1 - 014h]
mov edi, dword ptr [edx + edi*4]
mov edi, dword ptr [edi + 0Ch]
inc eax
cmp eax, ecx
mov dword ptr [ebp + ebx*4 - 024h], edi
jb short loc_7afd86
loc_7afda0:
push 010h
xor edx, edx
pop ecx
lea eax, [ebp - 024h]
loc_7afda8:
mov esi, dword ptr [eax]
shl esi, cl
add eax, 4
or edx, esi
inc ecx
inc ecx
cmp ecx, 018h
jb short loc_7afda8
mov eax, dword ptr [ebp + 014h]
pop edi
pop esi
mov dword ptr [eax], edx
xor eax, eax
pop ebx
leave
ret 010h
.text ends
end
