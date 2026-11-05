.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetMemberEi:near
public sub_699dd0
public loc_699de1
public loc_699dfd
public loc_699e19
.text segment byte public use32 'CODE'
sub_699dd0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
push edi
mov dword ptr [esi], 0
xor edi, edi
loc_699de1:
push edi
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_699dfd
push edi
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov ecx, dword ptr [esi]
mov dword ptr [esi + ecx*4 + 4], eax
inc dword ptr [esi]
loc_699dfd:
inc edi
cmp edi, 7
jl short loc_699de1
mov eax, dword ptr [esi]
cmp eax, 01Eh
jge short loc_699e19
mov ecx, 01Eh
lea edi, [esi + eax*4 + 4]
sub ecx, eax
xor eax, eax
rep stosd
loc_699e19:
pop edi
pop esi
pop ebx
ret 4
db 090h
.text ends
end
