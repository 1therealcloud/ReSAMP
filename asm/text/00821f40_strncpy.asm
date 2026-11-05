.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public strncpy
public loc_821f6c
public loc_821f8e
public loc_821f93
public loc_821fa6
public loc_821fae
public loc_821fb6
public loc_821fcc
public loc_821fd3
public loc_821fd8
public loc_821fdf
public loc_821fe5
public loc_821fef
public loc_822025
public loc_82202f
public loc_822039
public loc_82203d
public loc_822047
public loc_822049
public loc_822053
public loc_82205c
.text segment byte public use32 'CODE'
strncpy:
mov ecx, dword ptr [esp + 0Ch]
push edi
test ecx, ecx
je near ptr loc_821fdf
push esi
push ebx
mov ebx, ecx
mov esi, dword ptr [esp + 014h]
test esi, 3
mov edi, dword ptr [esp + 010h]
jne short loc_821f6c
shr ecx, 2
jne near ptr loc_821fef
jmp short loc_821f93
loc_821f6c:
mov al, byte ptr [esi]
add esi, 1
mov byte ptr [edi], al
add edi, 1
sub ecx, 1
je short loc_821fa6
test al, al
je short loc_821fae
test esi, 3
jne short loc_821f6c
mov ebx, ecx
shr ecx, 2
jne short loc_821fef
loc_821f8e:
and ebx, 3
je short loc_821fa6
loc_821f93:
mov al, byte ptr [esi]
add esi, 1
mov byte ptr [edi], al
add edi, 1
test al, al
je short loc_821fd8
sub ebx, 1
jne short loc_821f93
loc_821fa6:
mov eax, dword ptr [esp + 010h]
pop ebx
pop esi
pop edi
ret
loc_821fae:
test edi, 3
je short loc_821fcc
loc_821fb6:
mov byte ptr [edi], al
add edi, 1
sub ecx, 1
je near ptr loc_82205c
test edi, 3
jne short loc_821fb6
loc_821fcc:
mov ebx, ecx
shr ecx, 2
jne short loc_822047
loc_821fd3:
mov byte ptr [edi], al
add edi, 1
loc_821fd8:
sub ebx, 1
jne short loc_821fd3
pop ebx
pop esi
loc_821fdf:
mov eax, dword ptr [esp + 8]
pop edi
ret
loc_821fe5:
mov dword ptr [edi], edx
add edi, 4
sub ecx, 1
je short loc_821f8e
loc_821fef:
mov edx, 07EFEFEFFh
mov eax, dword ptr [esi]
add edx, eax
xor eax, 0FFFFFFFFh
xor eax, edx
mov edx, dword ptr [esi]
add esi, 4
test eax, 081010100h
je short loc_821fe5
test dl, dl
je short loc_822039
test dh, dh
je short loc_82202f
test edx, 0FF0000h
je short loc_822025
test edx, 0FF000000h
jne short loc_821fe5
mov dword ptr [edi], edx
jmp short loc_82203d
loc_822025:
and edx, 0FFFFh
mov dword ptr [edi], edx
jmp short loc_82203d
loc_82202f:
and edx, 0FFh
mov dword ptr [edi], edx
jmp short loc_82203d
loc_822039:
xor edx, edx
mov dword ptr [edi], edx
loc_82203d:
add edi, 4
xor eax, eax
sub ecx, 1
je short loc_822053
loc_822047:
xor eax, eax
loc_822049:
mov dword ptr [edi], eax
add edi, 4
sub ecx, 1
jne short loc_822049
loc_822053:
and ebx, 3
jne near ptr loc_821fd3
loc_82205c:
mov eax, dword ptr [esp + 010h]
pop ebx
pop esi
pop edi
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
