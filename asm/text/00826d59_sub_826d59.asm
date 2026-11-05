.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __cftof2:near
extern __fptostr:near
extern sub_82aad4:near
extern sub_832e1c:near
extern unk_8e31bc:byte
public sub_826d59
.text segment byte public use32 'CODE'
sub_826d59:
push ebp
mov ebp, esp
sub esp, 02Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push esi
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 02Ch]
push eax
lea eax, [ebp - 014h]
push eax
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + 4]
push dword ptr [eax]
call near ptr sub_832e1c
mov esi, dword ptr [ebp + 010h]
lea eax, [ebp - 014h]
push eax
mov eax, dword ptr [ebp - 010h]
add eax, esi
push eax
xor eax, eax
cmp dword ptr [ebp - 014h], 02Dh
sete al
add eax, dword ptr [ebp + 0Ch]
push eax
call near ptr __fptostr
push 0
push esi
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 014h]
call near ptr __cftof2
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
mov eax, dword ptr [ebp + 0Ch]
add esp, 028h
pop esi
call near ptr sub_82aad4
leave
ret
.text ends
end
