.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d13b0:near
extern sub_7d3e90:near
public sub_7d4380
public loc_7d43a5
public loc_7d43af
public loc_7d43c3
public loc_7d43d0
.text segment byte public use32 'CODE'
sub_7d4380:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push ebx
call near ptr sub_7d13b0
mov ebp, dword ptr [ebx + 0CCh]
add esp, 4
test eax, eax
mov dword ptr [ebx + 0D0h], ebp
jle short loc_7d43d0
push esi
push edi
mov dword ptr [esp + 014h], eax
loc_7d43a5:
mov esi, dword ptr [esp + 018h]
test ebp, ebp
jbe short loc_7d43c3
mov edi, ebp
loc_7d43af:
mov eax, dword ptr [esi]
push 0
push eax
push ebx
call near ptr sub_7d3e90
add esp, 0Ch
add esi, 4
dec edi
jne short loc_7d43af
loc_7d43c3:
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_7d43a5
pop edi
pop esi
loc_7d43d0:
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
