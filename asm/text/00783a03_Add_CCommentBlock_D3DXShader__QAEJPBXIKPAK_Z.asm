.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
public loc_783a25
public loc_783a30
public loc_783a3f
public loc_783a49
public loc_783a54
public loc_783a72
public loc_783a75
public loc_783a79
public loc_783a88
public loc_783a92
public loc_783a9e
public loc_783ab3
public loc_783ab7
public loc_783ad3
public loc_783af0
public loc_783af5
public loc_783b08
public loc_783b31
public loc_783b33
public loc_783b34
.text segment byte public use32 'CODE'
?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:
push ebp
mov ebp, esp
push ecx
push esi
push edi
mov edi, dword ptr [ebp + 0Ch]
test edi, edi
mov esi, ecx
mov dword ptr [ebp - 4], esi
je short loc_783a25
cmp dword ptr [ebp + 8], 0
jne short loc_783a25
mov eax, 080004005h
jmp near ptr loc_783b34
loc_783a25:
cmp edi, -1
jne short loc_783a3f
mov eax, dword ptr [ebp + 8]
lea edx, [eax + 1]
loc_783a30:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_783a30
sub eax, edx
inc eax
mov dword ptr [ebp + 0Ch], eax
mov edi, eax
loc_783a3f:
test byte ptr [ebp + 010h], 1
jne short loc_783a49
or dword ptr [ebp + 010h], 2
loc_783a49:
test byte ptr [ebp + 010h], 2
je short loc_783a79
mov eax, dword ptr [esi + 8]
jmp short loc_783a75
loc_783a54:
test byte ptr [eax + 8], 2
je short loc_783a72
cmp edi, dword ptr [eax + 4]
jne short loc_783a72
mov esi, dword ptr [ebp + 8]
mov ecx, edi
mov edi, dword ptr [eax]
xor edx, edx
repe cmpsb
je short loc_783a92
mov edi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp - 4]
loc_783a72:
mov eax, dword ptr [eax + 010h]
loc_783a75:
test eax, eax
jne short loc_783a54
loc_783a79:
push ebx
push 014h
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
jne short loc_783ab7
loc_783a88:
mov eax, 08007000Eh
jmp near ptr loc_783b33
loc_783a92:
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
je short loc_783a9e
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx], eax
loc_783a9e:
test byte ptr [ebp + 010h], 1
je short loc_783ab3
test byte ptr [ebp + 010h], 8
je short loc_783ab3
push dword ptr [ebp + 8]
call near ptr _ZdlPv
pop ecx
loc_783ab3:
xor eax, eax
jmp short loc_783b34
loc_783ab7:
test byte ptr [ebp + 010h], 1
jne short loc_783af0
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebx], eax
jne short loc_783ad3
push ebx
call near ptr _ZdlPv
pop ecx
jmp short loc_783a88
loc_783ad3:
mov esi, dword ptr [ebp + 8]
mov ecx, edi
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp - 4]
jmp short loc_783af5
loc_783af0:
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebx], eax
loc_783af5:
mov eax, dword ptr [ebp + 010h]
test al, 4
jne short loc_783b08
mov ecx, dword ptr [esi + 4]
add ecx, 3
and ecx, 0FFFFFFFCh
mov dword ptr [esi + 4], ecx
loc_783b08:
mov ecx, dword ptr [esi + 4]
mov dword ptr [ebx + 8], eax
lea eax, [ebx + 010h]
and dword ptr [eax], 0
mov dword ptr [ebx + 0Ch], ecx
mov dword ptr [ebx + 4], edi
mov ecx, dword ptr [esi + 0Ch]
add dword ptr [esi + 4], edi
mov dword ptr [ecx], ebx
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_783b31
mov ecx, dword ptr [ebx + 0Ch]
mov dword ptr [eax], ecx
loc_783b31:
xor eax, eax
loc_783b33:
pop ebx
loc_783b34:
pop edi
pop esi
leave
ret 010h
.text ends
end
