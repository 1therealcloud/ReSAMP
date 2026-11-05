.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_8093b0
public loc_8093d4
public loc_8093f0
.text segment byte public use32 'CODE'
sub_8093b0:
mov edx, dword ptr [esp + 4]
push ebx
push esi
push edi
mov ecx, dword ptr [edx + 0Ch]
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [edx + 4]
mov eax, ecx
imul eax, edi
mov ebx, dword ptr [edx]
sub esi, edi
dec esi
add eax, ebx
test esi, esi
jle short loc_8093f0
mov ebx, esi
push ebp
loc_8093d4:
lea esi, [ecx + eax*1]
mov ebp, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
mov ecx, dword ptr [edx + 0Ch]
add eax, ecx
dec ebx
jne short loc_8093d4
pop ebp
loc_8093f0:
mov eax, dword ptr [edx + 4]
pop edi
dec eax
pop esi
mov dword ptr [edx + 4], eax
mov eax, 1
pop ebx
ret
.text ends
end
