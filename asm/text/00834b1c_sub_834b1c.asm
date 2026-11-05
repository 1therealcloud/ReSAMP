.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ld12told:near
extern sub_82aad4:near
extern sub_8346e2:near
extern unk_8e31bc:byte
public sub_834b1c
public loc_834b5e
.text segment byte public use32 'CODE'
sub_834b1c:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push esi
mov dword ptr [ebp - 4], eax
xor eax, eax
push eax
push eax
push eax
push dword ptr [ebp + 014h]
lea eax, [ebp - 010h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push eax
call near ptr sub_8346e2
push dword ptr [ebp + 8]
mov esi, eax
lea eax, [ebp - 010h]
push eax
call near ptr __ld12told
add esp, 024h
cmp eax, 1
jne short loc_834b5e
or esi, 2
loc_834b5e:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
mov eax, esi
pop esi
call near ptr sub_82aad4
leave
ret
.text ends
end
