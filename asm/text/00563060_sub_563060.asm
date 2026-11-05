.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed:near
extern sub_562b00:near
public sub_563060
public loc_563077
public loc_563086
public loc_563092
public loc_56309f
public loc_5630a9
public loc_5630b2
public loc_5630c0
public loc_5630d5
.text segment byte public use32 'CODE'
sub_563060:
push ebx
mov ebx, dword ptr [esp + 8]
push edi
push ebx
mov edi, ecx
call near ptr _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed
test al, al
jne short loc_563077
pop edi
pop ebx
ret 4
loc_563077:
mov al, byte ptr [edi + 018h]
cmp al, byte ptr [edi + 019h]
jb short loc_5630b2
push esi
lea esi, [edi + 01F4h]
loc_563086:
push esi
push ebx
call near ptr sub_562b00
add esp, 8
xor ecx, ecx
loc_563092:
cmp dword ptr [esi + ecx*4], eax
je short loc_56309f
inc ecx
cmp ecx, 0Ah
jl short loc_563092
jmp short loc_5630a9
loc_56309f:
mov dword ptr [esi + ecx*4], 0
dec byte ptr [edi + 018h]
loc_5630a9:
mov cl, byte ptr [edi + 018h]
cmp cl, byte ptr [edi + 019h]
jae short loc_563086
pop esi
loc_5630b2:
xor eax, eax
lea ecx, [edi + 01F4h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5630c0:
cmp dword ptr [ecx], 0
je short loc_5630d5
inc eax
add ecx, 4
cmp eax, 0Ah
jl short loc_5630c0
pop edi
mov al, 1
pop ebx
ret 4
loc_5630d5:
inc byte ptr [edi + 018h]
mov dword ptr [edi + eax*4 + 01F4h], ebx
pop edi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
