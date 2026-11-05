.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ed1b0:near
public sub_5edd90
public loc_5eddbc
public loc_5eddc0
public loc_5eddd7
.text segment byte public use32 'CODE'
sub_5edd90:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
je short loc_5eddbc
mov ecx, dword ptr [esi + 8]
sub ecx, edi
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 014h], edx
jne short loc_5eddc0
loc_5eddbc:
xor edi, edi
jmp short loc_5eddd7
loc_5eddc0:
mov ecx, ebx
sub ecx, edi
mov eax, 066666667h
imul ecx
sar edx, 3
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov edi, edx
loc_5eddd7:
mov edx, dword ptr [esp + 018h]
push edx
push 1
push ecx
mov eax, esp
mov ecx, esi
mov dword ptr [eax], ebx
call near ptr sub_5ed1b0
mov ecx, dword ptr [esi + 4]
lea eax, [edi + edi*4]
pop edi
lea edx, [ecx + eax*4]
mov eax, dword ptr [esp + 0Ch]
pop esi
mov dword ptr [eax], edx
pop ebx
ret 0Ch
db 090h
.text ends
end
