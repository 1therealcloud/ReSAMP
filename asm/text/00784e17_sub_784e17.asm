.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern sub_784bd1:near
public sub_784e17
public loc_784e36
public loc_784e3d
public loc_784e61
public loc_784e66
public loc_784eb5
public loc_784eca
.text segment byte public use32 'CODE'
sub_784e17:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 024h]
cmp dword ptr [ebx + 0Ch], eax
jne near ptr loc_784eb5
test eax, eax
je short loc_784e36
add eax, eax
mov dword ptr [ebp - 4], eax
jmp short loc_784e3d
loc_784e36:
mov dword ptr [ebp - 4], 0100h
loc_784e3d:
mov eax, dword ptr [ebp - 4]
shl eax, 2
push eax
call near ptr _Znwj
mov edx, eax
test edx, edx
pop ecx
mov dword ptr [ebp - 8], edx
jne short loc_784e66
mov ecx, dword ptr [ebp + 8]
test ecx, ecx
je short loc_784e61
push 1
call near ptr sub_784bd1
loc_784e61:
or eax, 0FFFFFFFFh
jmp short loc_784eca
loc_784e66:
mov ecx, dword ptr [ebx + 0Ch]
shl ecx, 2
mov eax, ecx
shr ecx, 2
push esi
mov esi, dword ptr [ebx + 018h]
push edi
mov edi, edx
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 0Ch]
mov esi, dword ptr [ebp - 4]
mov ecx, esi
sub ecx, edi
shl ecx, 2
lea edi, [edx + edi*4]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
push dword ptr [ebx + 018h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 8]
pop ecx
pop edi
mov dword ptr [ebx + 024h], esi
mov dword ptr [ebx + 018h], eax
pop esi
loc_784eb5:
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [ebp + 8]
mov dword ptr [ecx + eax*4], edx
mov eax, dword ptr [ebx + 0Ch]
lea ecx, [eax + 1]
mov dword ptr [ebx + 0Ch], ecx
loc_784eca:
pop ebx
leave
ret 4
.text ends
end
