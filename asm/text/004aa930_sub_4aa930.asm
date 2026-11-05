.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4aa930
public loc_4aa944
public loc_4aa951
public loc_4aa976
public loc_4aa97d
public loc_4aa98a
.text segment byte public use32 'CODE'
sub_4aa930:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 8]
mov cl, byte ptr [eax + 01Bh]
push ebp
push edi
xor ebp, ebp
xor edi, edi
test cl, cl
jle short loc_4aa98a
push esi
loc_4aa944:
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + edi*4]
mov esi, dword ptr [ecx + 020h]
test esi, esi
je short loc_4aa97d
loc_4aa951:
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [edx + 01Ch]
mov ecx, dword ptr [eax + edi*4]
mov al, byte ptr [ecx + 4]
test al, al
jne short loc_4aa976
cmp ebx, dword ptr [esi + 028h]
jne short loc_4aa976
lea edx, [esp + 018h]
push edx
push 0
push esi
call dword ptr [esp + 020h]
add esp, 0Ch
inc ebp
loc_4aa976:
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_4aa951
loc_4aa97d:
mov eax, dword ptr [ebx + 8]
movsx ecx, byte ptr [eax + 01Bh]
inc edi
cmp edi, ecx
jl short loc_4aa944
pop esi
loc_4aa98a:
pop edi
mov eax, ebp
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
