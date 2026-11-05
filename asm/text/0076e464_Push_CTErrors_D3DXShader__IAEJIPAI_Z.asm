.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public ?Push@CTErrors@D3DXShader@@IAEJIPAI@Z
public loc_76e484
public loc_76e494
public loc_76e498
public loc_76e4a4
public loc_76e4ac
public loc_76e4c3
public loc_76e4c6
public loc_76e4d9
public loc_76e4e5
public loc_76e518
public loc_76e51b
public loc_76e557
public loc_76e55c
public loc_76e570
public loc_76e58a
public loc_76e593
.text segment byte public use32 'CODE'
?Push@CTErrors@D3DXShader@@IAEJIPAI@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
mov ebx, ecx
mov edx, dword ptr [ebx + 014h]
mov ecx, edx
push esi
push edi
xor edi, edi
mov eax, ecx
shr eax, 1
cmp ecx, edi
mov dword ptr [ebp - 0Ch], edi
mov dword ptr [ebp - 4], eax
jbe short loc_76e4ac
loc_76e484:
mov esi, dword ptr [ebx + 018h]
mov esi, dword ptr [esi + eax*4]
cmp dword ptr [ebp + 8], esi
jbe short loc_76e494
lea edi, [eax + 1]
jmp short loc_76e498
loc_76e494:
jae short loc_76e4a4
mov ecx, eax
loc_76e498:
lea eax, [ecx + edi*1]
shr eax, 1
cmp edi, ecx
mov dword ptr [ebp - 4], eax
jb short loc_76e484
loc_76e4a4:
cmp edi, ecx
jb near ptr loc_76e58a
loc_76e4ac:
mov ecx, edx
not ecx
inc ecx
and ecx, edx
cmp edx, ecx
jne near ptr loc_76e557
test edx, edx
je short loc_76e4c3
add edx, edx
jmp short loc_76e4c6
loc_76e4c3:
xor edx, edx
inc edx
loc_76e4c6:
mov eax, edx
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 8], eax
jne short loc_76e4e5
loc_76e4d9:
mov dword ptr [ebp - 0Ch], 08007000Eh
jmp near ptr loc_76e593
loc_76e4e5:
mov ecx, dword ptr [ebx + 014h]
mov esi, dword ptr [ebx + 01Ch]
shl ecx, 2
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
push dword ptr [ebx + 01Ch]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 8]
mov dword ptr [ebx + 01Ch], eax
mov eax, dword ptr [ebx + 014h]
test eax, eax
pop ecx
je short loc_76e518
add eax, eax
jmp short loc_76e51b
loc_76e518:
xor eax, eax
inc eax
loc_76e51b:
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp - 8], edi
je short loc_76e4d9
mov ecx, dword ptr [ebx + 014h]
mov esi, dword ptr [ebx + 018h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
push dword ptr [ebx + 018h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 8]
mov dword ptr [ebx + 018h], eax
mov eax, dword ptr [ebp - 4]
pop ecx
loc_76e557:
mov edx, dword ptr [ebx + 014h]
jmp short loc_76e570
loc_76e55c:
lea ecx, [ecx + edx*4]
mov esi, dword ptr [ecx - 4]
mov dword ptr [ecx], esi
mov ecx, dword ptr [ebx + 01Ch]
lea ecx, [ecx + edx*4]
mov esi, dword ptr [ecx - 4]
mov dword ptr [ecx], esi
dec edx
loc_76e570:
cmp edx, eax
mov ecx, dword ptr [ebx + 018h]
ja short loc_76e55c
mov edx, dword ptr [ebp + 8]
mov dword ptr [ecx + eax*4], edx
mov ecx, dword ptr [ebx + 01Ch]
mov dword ptr [ecx + eax*4], 1
inc dword ptr [ebx + 014h]
loc_76e58a:
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
je short loc_76e593
mov dword ptr [ecx], eax
loc_76e593:
push 0
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 0Ch]
pop ecx
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
