.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
public sub_7d2da0
public loc_7d2ded
.text segment byte public use32 'CODE'
sub_7d2da0:
push esi
mov esi, dword ptr [esp + 0Ch]
imul esi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 8]
push edi
push esi
push eax
call near ptr sub_7debd0
mov edx, eax
add esp, 8
xor eax, eax
cmp esi, 08000h
mov edi, edx
jbe short loc_7d2ded
mov ecx, 02000h
rep stosd
lea ecx, [esi - 08000h]
lea edi, [edx + 08000h]
mov esi, ecx
shr ecx, 2
rep stosd
mov ecx, esi
and ecx, 3
rep stosb
pop edi
mov eax, edx
pop esi
ret
loc_7d2ded:
mov ecx, esi
shr ecx, 2
rep stosd
mov ecx, esi
and ecx, 3
rep stosb
pop edi
mov eax, edx
pop esi
ret
.text ends
end
