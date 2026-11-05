.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __cftoe2:near
extern __cftof2:near
extern __fptostr:near
extern sub_82aad4:near
extern sub_832e1c:near
extern unk_8e31bc:byte
public sub_826dc1
public loc_826e23
public loc_826e2d
public loc_826e3d
public loc_826e4e
.text segment byte public use32 'CODE'
sub_826dc1:
push ebp
mov ebp, esp
sub esp, 02Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
mov dword ptr [ebp - 4], eax
push edi
lea eax, [ebp - 02Ch]
push eax
lea eax, [ebp - 014h]
push eax
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + 4]
push dword ptr [eax]
call near ptr sub_832e1c
mov esi, dword ptr [ebp - 010h]
mov ebx, dword ptr [ebp + 010h]
xor eax, eax
dec esi
cmp dword ptr [ebp - 014h], 02Dh
sete al
add eax, dword ptr [ebp + 0Ch]
mov edi, eax
lea eax, [ebp - 014h]
push eax
push ebx
push edi
call near ptr __fptostr
mov eax, dword ptr [ebp - 010h]
add esp, 01Ch
dec eax
cmp esi, eax
setl cl
cmp eax, -4
jl short loc_826e3d
cmp eax, ebx
jge short loc_826e3d
test cl, cl
je short loc_826e2d
loc_826e23:
mov al, byte ptr [edi]
inc edi
test al, al
jne short loc_826e23
and byte ptr [edi - 2], al
loc_826e2d:
push 1
push ebx
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 014h]
call near ptr __cftof2
jmp short loc_826e4e
loc_826e3d:
push 1
push dword ptr [ebp + 014h]
lea eax, [ebp - 014h]
push ebx
mov ebx, dword ptr [ebp + 0Ch]
call near ptr __cftoe2
loc_826e4e:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
add esp, 0Ch
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
