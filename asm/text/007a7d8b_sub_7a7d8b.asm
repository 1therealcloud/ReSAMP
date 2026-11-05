.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7a6ed9:near
extern unk_8dd010:byte
public sub_7a7d8b
public loc_7a7daa
public loc_7a7dd2
public loc_7a7df1
public loc_7a7e05
public loc_7a7e12
public loc_7a7e2f
public loc_7a7e34
public loc_7a7e47
public loc_7a7e49
public loc_7a7e4b
public loc_7a7e50
.text segment byte public use32 'CODE'
sub_7a7d8b:
push ebp
mov ebp, esp
sub esp, 024h
mov eax, dword ptr [ebp + 8]
push ebx
mov ebx, dword ptr [eax]
and ebx, 0FFFFFFh
mov dword ptr [ebp - 010h], ecx
jne short loc_7a7daa
xor eax, eax
inc eax
jmp near ptr loc_7a7e4b
loc_7a7daa:
mov eax, dword ptr [eax + 4]
xor edx, edx
div ebx
and dword ptr [ebp - 0Ch], 0
push esi
push edi
test eax, eax
mov dword ptr [ebp - 014h], eax
jbe near ptr loc_7a7e47
mov esi, dword ptr [ecx + 090h]
shl esi, 01Eh
sar esi, 01Fh
and dword ptr [ebp - 8], 0
loc_7a7dd2:
or eax, 0FFFFFFFFh
lea edi, [ebp - 024h]
stosd
stosd
stosd
xor ecx, ecx
test ebx, ebx
stosd
jbe short loc_7a7e05
mov eax, dword ptr [ebp - 010h]
mov edx, dword ptr [eax + 014h]
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 8]
add eax, dword ptr [ebp - 8]
loc_7a7df1:
mov edi, dword ptr [eax]
mov edi, dword ptr [edx + edi*4]
mov edi, dword ptr [edi + 0Ch]
mov dword ptr [ebp + ecx*4 - 024h], edi
inc ecx
add eax, 4
cmp ecx, ebx
jb short loc_7a7df1
loc_7a7e05:
test esi, esi
je short loc_7a7e34
xor edi, edi
mov dword ptr [ebp - 4], offset unk_8dd010
loc_7a7e12:
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 010h]
lea eax, [ebp - 024h]
push eax
call near ptr sub_7a6ed9
test eax, eax
jne short loc_7a7e2f
add dword ptr [ebp - 4], 010h
inc edi
cmp edi, 8
jb short loc_7a7e12
loc_7a7e2f:
cmp edi, 8
je short loc_7a7e50
loc_7a7e34:
inc dword ptr [ebp - 0Ch]
mov eax, ebx
shl eax, 2
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp - 014h]
jb short loc_7a7dd2
loc_7a7e47:
xor eax, eax
loc_7a7e49:
pop edi
pop esi
loc_7a7e4b:
pop ebx
leave
ret 4
loc_7a7e50:
xor eax, eax
inc eax
jmp short loc_7a7e49
.text ends
end
