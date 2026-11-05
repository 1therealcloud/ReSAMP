.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7887a3:near
public sub_7887fd
public loc_78881e
public loc_788830
public loc_788855
public loc_788863
public loc_788869
public loc_788870
public loc_788872
.text segment byte public use32 'CODE'
sub_7887fd:
push ebp
mov ebp, esp
push esi
push edi
push dword ptr [ebp + 014h]
mov esi, ecx
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_7887a3
xor edi, edi
cmp eax, edi
jl short loc_788872
cmp dword ptr [esi + 0Ch], edi
jbe short loc_788870
push ebx
loc_78881e:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edi*4]
xor edx, edx
cmp dword ptr [eax + 024h], edx
jne short loc_788869
cmp dword ptr [eax + 014h], edx
jbe short loc_788869
loc_788830:
mov ecx, dword ptr [eax + 018h]
mov ebx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ebx + ecx*4]
mov ebx, dword ptr [ebp + 014h]
cmp ebx, dword ptr [eax + 030h]
jne short loc_788855
cmp dword ptr [ecx + 024h], 0
je short loc_788863
mov ecx, dword ptr [ebp + 010h]
add dword ptr [ecx], 0FFFF0000h
jmp short loc_788863
loc_788855:
cmp ebx, dword ptr [ecx + 030h]
jne short loc_788863
mov ecx, dword ptr [ebp + 010h]
add dword ptr [ecx], 010000h
loc_788863:
inc edx
cmp edx, dword ptr [eax + 014h]
jb short loc_788830
loc_788869:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_78881e
pop ebx
loc_788870:
xor eax, eax
loc_788872:
pop edi
pop esi
pop ebp
ret 010h
.text ends
end
