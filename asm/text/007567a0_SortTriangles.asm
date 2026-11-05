.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _SortTriangles
public loc_7567c2
public loc_7567d6
public loc_7567f6
public loc_75680a
public loc_75681b
public loc_756823
.text segment byte public use32 'CODE'
_SortTriangles:
mov ecx, dword ptr [esp + 4]
xor eax, eax
xor edx, edx
push ebp
mov ax, word ptr [ecx]
mov dx, word ptr [ecx + 2]
xor ebp, ebp
push esi
mov bp, word ptr [ecx + 4]
cmp eax, edx
push edi
jbe short loc_7567c2
mov ecx, eax
mov eax, edx
mov edx, ecx
loc_7567c2:
cmp edx, ebp
jbe short loc_7567d6
mov ecx, edx
mov edx, ebp
cmp eax, edx
mov ebp, ecx
jbe short loc_7567d6
mov ecx, eax
mov eax, edx
mov edx, ecx
loc_7567d6:
push ebx
mov ebx, dword ptr [esp + 018h]
xor esi, esi
xor ecx, ecx
mov si, word ptr [ebx]
mov cx, word ptr [ebx + 2]
xor edi, edi
cmp esi, ecx
mov di, word ptr [ebx + 4]
jbe short loc_7567f6
mov ebx, esi
mov esi, ecx
mov ecx, ebx
loc_7567f6:
cmp ecx, edi
jbe short loc_75680a
mov ebx, ecx
mov ecx, edi
cmp esi, ecx
mov edi, ebx
jbe short loc_75680a
mov ebx, esi
mov esi, ecx
mov ecx, ebx
loc_75680a:
cmp eax, esi
pop ebx
jne short loc_756823
cmp edx, ecx
jne short loc_75681b
mov eax, ebp
sub eax, edi
pop edi
pop esi
pop ebp
ret
loc_75681b:
mov eax, edx
pop edi
pop esi
sub eax, ecx
pop ebp
ret
loc_756823:
sub eax, esi
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
