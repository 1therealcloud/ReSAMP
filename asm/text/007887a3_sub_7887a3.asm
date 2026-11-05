.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7887a3
public loc_7887ba
public loc_7887cd
public loc_7887d0
public loc_7887f4
public loc_7887f6
public loc_7887f8
.text segment byte public use32 'CODE'
sub_7887a3:
push ebp
mov ebp, esp
push ecx
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [ebp + 010h]
cmp ecx, dword ptr [esi + 030h]
jne short loc_7887ba
xor eax, eax
jmp short loc_7887f8
loc_7887ba:
push ebx
mov ebx, dword ptr [ebp + 0Ch]
push edi
mov dword ptr [esi + 030h], ecx
inc dword ptr [ebx]
xor edi, edi
cmp dword ptr [esi + 014h], edi
jbe short loc_7887f4
jmp short loc_7887d0
loc_7887cd:
mov ecx, dword ptr [ebp + 010h]
loc_7887d0:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + edi*4]
mov edx, dword ptr [edx + 018h]
mov eax, dword ptr [edx + eax*4]
push ecx
mov ecx, dword ptr [ebp - 4]
push ebx
push eax
call near ptr sub_7887a3
test eax, eax
jl short loc_7887f6
inc edi
cmp edi, dword ptr [esi + 014h]
jb short loc_7887cd
loc_7887f4:
xor eax, eax
loc_7887f6:
pop edi
pop ebx
loc_7887f8:
pop esi
leave
ret 0Ch
.text ends
end
