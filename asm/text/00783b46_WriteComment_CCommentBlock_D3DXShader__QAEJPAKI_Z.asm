.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z
public loc_783b60
public loc_783b6f
public loc_783b77
public loc_783b81
public loc_783bb0
public loc_783be2
public loc_783c09
public loc_783c2c
.text segment byte public use32 'CODE'
?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 0Ch]
cmp ebx, -1
jne short loc_783b60
mov ebx, dword ptr [ecx + 4]
add ebx, 3
shr ebx, 2
inc ebx
inc ebx
jmp short loc_783b6f
loc_783b60:
mov eax, dword ptr [ecx + 4]
add eax, 3
shr eax, 2
inc eax
inc eax
cmp ebx, eax
jb short loc_783b77
loc_783b6f:
cmp ebx, 08000h
jbe short loc_783b81
loc_783b77:
mov eax, 080004005h
jmp near ptr loc_783c2c
loc_783b81:
mov eax, dword ptr [ebp + 8]
and dword ptr [ebp + 8], 0
lea edx, [ebx - 1]
and edx, 07FFFh
shl edx, 010h
or edx, 0FFFEh
mov dword ptr [eax], edx
mov edx, dword ptr [ecx]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 8]
add eax, 8
test edx, edx
push edi
mov dword ptr [ebp + 0Ch], eax
je short loc_783c09
push esi
loc_783bb0:
test byte ptr [edx + 8], 4
jne short loc_783be2
mov eax, dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 0Ch]
lea ecx, [eax + 3]
and ecx, 0FFFFFFFCh
sub ecx, eax
mov dword ptr [ebp - 4], ecx
mov esi, ecx
shr ecx, 2
mov eax, 0ABABABABh
rep stosd
mov ecx, esi
and ecx, 3
rep stosb
mov eax, esi
add dword ptr [ebp + 0Ch], eax
add dword ptr [ebp + 8], eax
loc_783be2:
mov ecx, dword ptr [edx + 4]
mov esi, dword ptr [edx]
mov edi, dword ptr [ebp + 0Ch]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 010h]
add dword ptr [ebp + 0Ch], eax
add dword ptr [ebp + 8], eax
test edx, edx
jne short loc_783bb0
pop esi
loc_783c09:
mov edi, dword ptr [ebp + 0Ch]
lea ecx, [ebx*4 - 8]
sub ecx, dword ptr [ebp + 8]
mov eax, 0ABABABABh
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor eax, eax
pop edi
loc_783c2c:
pop ebx
leave
ret 8
.text ends
end
