.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_784bd1:near
extern sub_785538:near
public sub_785f11
public loc_785f20
public loc_785f40
public loc_785f47
public loc_785f4d
public loc_785f59
public loc_785f77
.text segment byte public use32 'CODE'
sub_785f11:
push ebx
push ebp
push esi
mov esi, ecx
xor ebx, ebx
xor ebp, ebp
cmp dword ptr [esi + 0Ch], ebx
push edi
jbe short loc_785f4d
loc_785f20:
mov eax, dword ptr [esi + 018h]
mov edi, dword ptr [eax + ebp*4]
mov ecx, edi
call near ptr sub_785538
test eax, eax
je short loc_785f40
test edi, edi
je short loc_785f47
push 1
mov ecx, edi
call near ptr sub_784bd1
jmp short loc_785f47
loc_785f40:
mov eax, dword ptr [esi + 018h]
mov dword ptr [eax + ebx*4], edi
inc ebx
loc_785f47:
inc ebp
cmp ebp, dword ptr [esi + 0Ch]
jb short loc_785f20
loc_785f4d:
mov ecx, dword ptr [esi + 0Ch]
xor eax, eax
cmp ebx, ecx
jne short loc_785f59
inc eax
jmp short loc_785f77
loc_785f59:
mov edx, dword ptr [esi + 018h]
sub ecx, ebx
shl ecx, 2
lea edi, [edx + ebx*4]
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov dword ptr [esi + 0Ch], ebx
xor eax, eax
loc_785f77:
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
