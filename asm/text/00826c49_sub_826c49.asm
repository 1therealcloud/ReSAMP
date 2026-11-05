.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __cftoe2:near
extern __fptostr:near
extern sub_82aad4:near
extern sub_832e1c:near
extern unk_8e31bc:byte
public sub_826c49
.text segment byte public use32 'CODE'
sub_826c49:
push ebp
mov ebp, esp
sub esp, 02Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov dword ptr [ebp - 4], eax
push esi
lea eax, [ebp - 02Ch]
push eax
lea eax, [ebp - 014h]
push eax
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + 4]
push dword ptr [eax]
call near ptr sub_832e1c
mov esi, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 0Ch]
lea eax, [ebp - 014h]
push eax
lea eax, [esi + 1]
push eax
xor eax, eax
cmp dword ptr [ebp - 014h], 02Dh
mov edx, ebx
sete al
xor ecx, ecx
test esi, esi
setg cl
add edx, eax
add ecx, edx
push ecx
call near ptr __fptostr
push 0
push dword ptr [ebp + 014h]
lea eax, [ebp - 014h]
push esi
call near ptr __cftoe2
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
add esp, 028h
pop esi
mov eax, ebx
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
