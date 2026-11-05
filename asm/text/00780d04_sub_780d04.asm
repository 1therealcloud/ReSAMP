.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __ftol:near
extern unk_858c54:byte
extern unk_858f08:byte
public sub_780d04
public loc_780d15
public loc_780d47
public loc_780d5f
public loc_780d85
public loc_780db2
public loc_780dbe
public loc_780de1
public loc_780df2
public loc_780e0a
.text segment byte public use32 'CODE'
sub_780d04:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 8]
push ebx
push esi
push edi
mov ebx, ecx
lea esi, [eax + 1]
loc_780d15:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_780d15
mov ecx, dword ptr [ebx + 010h]
sub eax, esi
mov edi, eax
mov eax, dword ptr [ebx + 014h]
sub eax, edi
dec eax
add ecx, 4
cmp ecx, eax
mov dword ptr [ebp - 010h], edi
jbe near ptr loc_780de1
mov esi, dword ptr [ebx + 8]
fild dword ptr [ebx + 8]
test esi, esi
jge short loc_780d47
fadd dword ptr ds:[unk_858c54]
loc_780d47:
fmul dword ptr ds:[unk_858f08]
call near ptr __ftol
lea ecx, [esi + edi*1]
cmp ecx, eax
mov dword ptr [ebp - 4], ecx
ja short loc_780d5f
mov dword ptr [ebp - 4], eax
loc_780d5f:
mov edi, dword ptr [ebp - 4]
lea eax, [edi + 3]
shr eax, 2
shl eax, 2
push eax
call near ptr _Znwj
mov edx, eax
test edx, edx
pop ecx
mov dword ptr [ebp - 8], edx
jne short loc_780d85
mov eax, 08007000Eh
jmp near ptr loc_780e0a
loc_780d85:
mov esi, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebx + 0Ch]
sub ecx, esi
add ecx, dword ptr [ebx + 8]
sub edx, ecx
mov eax, ecx
add edx, edi
shr ecx, 2
mov edi, edx
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [ebp - 8]
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 0Ch], edx
sub edx, dword ptr [ebx + 014h]
jmp short loc_780dbe
loc_780db2:
mov ecx, dword ptr [eax]
add ecx, edx
mov dword ptr [esi], ecx
add esi, 4
add eax, 4
loc_780dbe:
cmp eax, dword ptr [ebx + 010h]
jb short loc_780db2
push dword ptr [ebx + 0Ch]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 8]
mov dword ptr [ebx + 0Ch], eax
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebx + 8], eax
mov eax, dword ptr [ebp - 0Ch]
pop ecx
mov dword ptr [ebx + 010h], esi
mov dword ptr [ebx + 014h], eax
loc_780de1:
mov ecx, dword ptr [ebp + 8]
or eax, 0FFFFFFFFh
sub eax, dword ptr [ebp - 010h]
add dword ptr [ebx + 014h], eax
mov eax, dword ptr [ebx + 014h]
mov edx, eax
loc_780df2:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_780df2
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 014h]
mov dword ptr [eax], ecx
add dword ptr [ebx + 010h], 4
xor eax, eax
loc_780e0a:
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end
