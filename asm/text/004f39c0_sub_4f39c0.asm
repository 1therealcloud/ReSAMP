.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __CxxThrowException@8:near
extern _eh_handler_4f39c0:near
public sub_4f39c0
public loc_4f39fb
public loc_4f3a15
public loc_4f3a35
public loc_4f3a3e
public loc_4f3a50
public loc_4f3a53
public loc_4f3a69
public loc_4f3a81
public loc_4f3a96
public loc_4f3aad
public loc_4f3ac2
.text segment byte public use32 'CODE'
sub_4f39c0:
push ebp
mov ebp, esp
push -1
push offset _eh_handler_4f39c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
mov eax, dword ptr [ebp + 8]
push ebx
push esi
mov esi, eax
or esi, 0Fh
cmp esi, -2
push edi
mov ebx, ecx
mov dword ptr [ebp - 010h], esp
mov dword ptr [ebp - 018h], ebx
mov dword ptr [ebp - 014h], esi
jbe short loc_4f39fb
mov dword ptr [ebp - 014h], eax
mov esi, eax
loc_4f39fb:
lea eax, [esi + 1]
push eax
mov dword ptr [ebp - 4], 0
call near ptr _Znwj
mov edx, eax
add esp, 4
mov dword ptr [ebp + 8], edx
jmp short loc_4f3a3e
loc_4f3a15:
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp - 014h], eax
inc eax
mov dword ptr [ebp - 010h], esp
push eax
mov byte ptr [ebp - 4], 2
call near ptr _Znwj
mov dword ptr [ebp + 8], eax
add esp, 4
mov eax, offset loc_4f3a35
ret
loc_4f3a35:
mov ebx, dword ptr [ebp - 018h]
mov esi, dword ptr [ebp - 014h]
mov edx, dword ptr [ebp + 8]
loc_4f3a3e:
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
jbe short loc_4f3a69
cmp dword ptr [ebx + 018h], 010h
jb short loc_4f3a50
mov esi, dword ptr [ebx + 4]
jmp short loc_4f3a53
loc_4f3a50:
lea esi, [ebx + 4]
loc_4f3a53:
mov eax, ecx
shr ecx, 2
mov edi, edx
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [ebp - 014h]
mov ecx, dword ptr [ebp + 0Ch]
loc_4f3a69:
cmp dword ptr [ebx + 018h], 010h
jb short loc_4f3a81
mov eax, dword ptr [ebx + 4]
push eax
call near ptr _ZdlPv
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
add esp, 4
loc_4f3a81:
cmp esi, 010h
lea eax, [ebx + 4]
mov byte ptr [eax], 0
mov dword ptr [eax], edx
mov dword ptr [ebx + 018h], esi
mov dword ptr [ebx + 014h], ecx
jb short loc_4f3a96
mov eax, edx
loc_4f3a96:
pop edi
mov byte ptr [eax + ecx*1], 0
mov ecx, dword ptr [ebp - 0Ch]
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 8
loc_4f3aad:
mov esi, dword ptr [ebp - 018h]
cmp dword ptr [esi + 018h], 010h
jb short loc_4f3ac2
mov eax, dword ptr [esi + 4]
push eax
call near ptr _ZdlPv
add esp, 4
loc_4f3ac2:
push 0
mov dword ptr [esi + 018h], 0Fh
mov dword ptr [esi + 014h], 0
push 0
mov byte ptr [esi + 4], 0
call near ptr __CxxThrowException@8
db 0CCh ; int3 
nop
nop
.text ends
end
