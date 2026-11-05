.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d0720:near
extern sub_7d13b0:near
public sub_7d06c0
public loc_7d06e3
public loc_7d06eb
public loc_7d0705
public loc_7d0713
.text segment byte public use32 'CODE'
sub_7d06c0:
push ebx
mov ebx, dword ptr [esp + 8]
push ebx
call near ptr sub_7d13b0
add esp, 4
test eax, eax
jle short loc_7d0713
mov ecx, dword ptr [ebx + 0CCh]
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov dword ptr [esp + 014h], eax
loc_7d06e3:
xor esi, esi
mov edi, ebp
test ecx, ecx
jbe short loc_7d0705
loc_7d06eb:
mov eax, dword ptr [edi]
push eax
push ebx
call near ptr sub_7d0720
mov ecx, dword ptr [ebx + 0CCh]
add esp, 8
inc esi
add edi, 4
cmp esi, ecx
jb short loc_7d06eb
loc_7d0705:
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_7d06e3
pop edi
pop esi
pop ebp
loc_7d0713:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
