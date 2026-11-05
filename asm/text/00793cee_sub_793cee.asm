.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_782811:near
extern sub_782878:near
extern sub_79280e:near
extern sub_792897:near
extern sub_792c08:near
extern sub_792cd0:near
public sub_793cee
public loc_793d2d
public loc_793d48
public loc_793d95
public loc_793da3
public loc_793da9
public loc_793db3
public loc_793db9
public loc_793dc6
public loc_793dc9
public loc_793dd4
public loc_793de0
public loc_793deb
public loc_793dfd
.text segment byte public use32 'CODE'
sub_793cee:
push ebp
mov ebp, esp
sub esp, 05Ch
push esi
push edi
push dword ptr [ebp + 8]
xor edi, edi
mov esi, ecx
mov dword ptr [ebp - 014h], edi
call near ptr sub_79280e
push dword ptr [ebp + 0Ch]
mov ecx, esi
mov dword ptr [ebp - 8], eax
call near ptr sub_79280e
push dword ptr [ebp + 0Ch]
mov ecx, esi
push dword ptr [ebp + 8]
mov dword ptr [ebp - 0Ch], eax
call near ptr sub_792897
test eax, eax
je short loc_793d2d
xor eax, eax
jmp near ptr loc_793dfd
loc_793d2d:
push ebx
lea ecx, [ebp - 05Ch]
xor ebx, ebx
mov dword ptr [ebp - 4], edi
call near ptr sub_782811
lea ecx, [ebp - 038h]
call near ptr sub_782811
cmp dword ptr [ebp - 8], ebx
jbe short loc_793db9
loc_793d48:
cmp edi, dword ptr [ebp - 0Ch]
jae short loc_793db9
lea eax, [ebp - 05Ch]
push eax
push edi
push dword ptr [ebp + 8]
mov ecx, esi
call near ptr sub_792c08
test eax, eax
jl short loc_793da3
lea eax, [ebp - 038h]
push eax
push edi
push dword ptr [ebp + 0Ch]
mov ecx, esi
call near ptr sub_792c08
test eax, eax
jl short loc_793da3
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 038h]
push eax
lea eax, [ebp - 05Ch]
push eax
mov ecx, esi
call near ptr sub_792cd0
test eax, eax
jl short loc_793da3
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebp - 048h]
je short loc_793d95
xor ebx, ebx
inc ebx
loc_793d95:
cmp eax, dword ptr [ebp - 024h]
je short loc_793da9
mov dword ptr [ebp - 4], 1
jmp short loc_793da9
loc_793da3:
xor ebx, ebx
inc ebx
mov dword ptr [ebp - 4], ebx
loc_793da9:
test ebx, ebx
je short loc_793db3
cmp dword ptr [ebp - 4], 0
jne short loc_793db9
loc_793db3:
inc edi
cmp edi, dword ptr [ebp - 8]
jb short loc_793d48
loc_793db9:
mov eax, dword ptr [ebp - 8]
cmp dword ptr [ebp - 0Ch], eax
jae short loc_793dc6
push 4
pop esi
jmp short loc_793dc9
loc_793dc6:
mov esi, dword ptr [ebp - 014h]
loc_793dc9:
test ebx, ebx
pop ebx
je short loc_793dd4
add esi, 0200h
loc_793dd4:
cmp dword ptr [ebp - 4], 0
je short loc_793de0
add esi, 010000h
loc_793de0:
cmp eax, dword ptr [ebp - 0Ch]
jae short loc_793deb
add esi, 0800000h
loc_793deb:
lea ecx, [ebp - 038h]
call near ptr sub_782878
lea ecx, [ebp - 05Ch]
call near ptr sub_782878
mov eax, esi
loc_793dfd:
pop edi
pop esi
leave
ret 8
.text ends
end
