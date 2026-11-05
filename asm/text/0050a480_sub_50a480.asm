.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_50a3b0:near
public sub_50a480
public loc_50a4a2
public loc_50a4b0
public loc_50a4bf
public loc_50a4e4
.text segment byte public use32 'CODE'
sub_50a480:
mov edx, dword ptr [ecx + 0D54h]
push edi
mov edi, dword ptr [esp + 8]
movsx eax, word ptr [edi + 022h]
cmp eax, edx
je short loc_50a4e4
push ebx
push esi
call near ptr sub_50a3b0
lea eax, [ecx + 0CF4h]
xor esi, esi
loc_50a4a2:
mov edx, dword ptr [eax]
test edx, edx
jl short loc_50a4b0
movsx ebx, word ptr [edi + 022h]
cmp edx, ebx
je short loc_50a4bf
loc_50a4b0:
add eax, 010h
inc esi
cmp esi, 5
jl short loc_50a4a2
pop esi
pop ebx
pop edi
ret 4
loc_50a4bf:
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 0D48h], edx
mov edx, dword ptr [eax]
mov dword ptr [ecx + 0D54h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 0D4Ch], edx
mov eax, dword ptr [eax + 0Ch]
pop esi
mov dword ptr [ecx + 0D50h], eax
pop ebx
loc_50a4e4:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
