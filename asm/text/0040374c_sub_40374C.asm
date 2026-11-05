.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_403638:near
extern _sub_403B7D:near
public _sub_40374C
public loc_40377d
public loc_40379c
public loc_4037d3
public loc_403812
public loc_40381f
public loc_40382d
public loc_40384d
public loc_40385f
public loc_403877
public loc_403892
public loc_4038a4
public loc_4038b5
public loc_4038c4
public loc_4038d0
public loc_4038e9
.text segment byte public use32 'CODE'
_sub_40374C:
sub esp, 088h
mov eax, dword ptr [esp + 090h]
push ebx
push esi
mov esi, dword ptr [esp + 094h]
lea ebx, [eax + 7]
shr ebx, 3
and eax, 7
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 010h], eax
jne short loc_40377d
mov dword ptr [esp + 010h], 8
loc_40377d:
push ebp
push edi
lea eax, [ebx - 1]
xor edx, edx
xor ecx, ecx
xor edi, edi
test eax, eax
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 01Ch], edi
jbe near ptr loc_40384d
loc_40379c:
mov ebp, dword ptr [esi]
xor ebp, ecx
mov ecx, dword ptr [esi + 4]
xor ecx, edx
mov dword ptr [esi], ebp
test edi, edi
mov dword ptr [esi + 4], ecx
jne short loc_40381f
cmp ebx, 2
push edi
jbe short loc_403812
lea eax, [esp + 02Ch]
push eax
push esi
call near ptr _sub_403B7D
mov edi, dword ptr [esp + 034h]
add esp, 0Ch
mov dword ptr [esp + 030h], edi
lea eax, [esp + 030h]
mov ebx, 019h
loc_4037d3:
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 02Ch]
add ecx, edx
mov ebp, edi
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [eax]
and edx, 01Fh
mov ecx, 020h
sub ecx, edx
add eax, 4
shl ebp, cl
mov ecx, edx
mov edx, ebp
mov ebp, edi
shr ebp, cl
or edx, ebp
mov ebp, dword ptr [esp + 034h]
xor ebp, edx
dec ebx
mov dword ptr [esp + 034h], ebp
jne short loc_4037d3
mov ebx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
jmp short loc_40382d
loc_403812:
push 0
push esi
call near ptr _sub_403B7D
add esp, 0Ch
jmp short loc_40382d
loc_40381f:
lea eax, [esp + 030h]
push eax
push esi
call near ptr _sub_403638
add esp, 8
loc_40382d:
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
add esi, 8
inc edi
lea eax, [ebx - 1]
mov dword ptr [esp + 010h], ecx
cmp edi, eax
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 01Ch], edi
jb near ptr loc_40379c
loc_40384d:
mov eax, dword ptr [esp + 018h]
xor edi, edi
test eax, eax
jbe short loc_403877
mov ebp, esi
lea ecx, [esp + 010h]
sub ebp, ecx
loc_40385f:
mov cl, byte ptr [esp + edi*1 + 010h]
lea eax, [esp + edi*1 + 010h]
mov dl, byte ptr [eax + ebp*1]
xor cl, dl
inc edi
mov byte ptr [eax], cl
mov eax, dword ptr [esp + 018h]
cmp edi, eax
jb short loc_40385f
loc_403877:
pop edi
cmp ebx, 2
pop ebp
jbe short loc_403892
lea eax, [esp + 028h]
lea ecx, [esp + 8]
push eax
push ecx
call near ptr _sub_403638
add esp, 8
jmp short loc_4038b5
loc_403892:
cmp ebx, 1
jne short loc_4038a4
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
loc_4038a4:
push 0
lea ecx, [esp + 0Ch]
push 0
push ecx
call near ptr _sub_403B7D
add esp, 0Ch
loc_4038b5:
cmp ebx, 1
jbe short loc_4038e9
mov ecx, dword ptr [esp + 010h]
xor eax, eax
test ecx, ecx
jbe short loc_4038d0
loc_4038c4:
mov dl, byte ptr [eax + esi*1 - 8]
mov byte ptr [eax + esi*1], dl
inc eax
cmp eax, ecx
jb short loc_4038c4
loc_4038d0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi - 8], eax
mov dword ptr [esi - 4], ecx
pop esi
xor eax, eax
pop ebx
add esp, 088h
ret
loc_4038e9:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi], edx
mov dword ptr [esi + 4], eax
pop esi
xor eax, eax
pop ebx
add esp, 088h
ret
db 090h
.text ends
end
