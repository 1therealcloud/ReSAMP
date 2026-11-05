.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ed750:near
public sub_5ede50
public loc_5ede7b
public loc_5ede7f
public loc_5ede95
.text segment byte public use32 'CODE'
sub_5ede50:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
je short loc_5ede7b
mov ecx, dword ptr [esi + 8]
sub ecx, edi
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 014h], edx
jne short loc_5ede7f
loc_5ede7b:
xor edi, edi
jmp short loc_5ede95
loc_5ede7f:
mov ecx, ebx
sub ecx, edi
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov edi, edx
loc_5ede95:
mov edx, dword ptr [esp + 018h]
push edx
push 1
push ecx
mov eax, esp
mov ecx, esi
mov dword ptr [eax], ebx
call near ptr sub_5ed750
mov ecx, dword ptr [esi + 4]
lea eax, [edi + edi*2]
pop edi
lea edx, [ecx + eax*4]
mov eax, dword ptr [esp + 0Ch]
pop esi
mov dword ptr [eax], edx
pop ebx
ret 0Ch
db 090h,090h,090h
.text ends
end
