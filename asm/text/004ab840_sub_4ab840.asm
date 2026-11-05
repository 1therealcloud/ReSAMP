.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ab840
public loc_4ab858
public loc_4ab87a
public loc_4ab88e
public loc_4ab890
.text segment byte public use32 'CODE'
sub_4ab840:
push ebx
push ebp
push esi
mov ebp, ecx
mov ecx, dword ptr [ebp + 8]
push edi
xor al, al
xor edi, edi
test ecx, ecx
jle short loc_4ab890
mov ebx, dword ptr [esp + 014h]
lea esi, [ebp + 0Ch]
loc_4ab858:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ab87a
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
cmp eax, 020h
jne short loc_4ab87a
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_4ab87a
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, ebx
je short loc_4ab88e
loc_4ab87a:
mov eax, dword ptr [ebp + 8]
inc edi
add esi, 4
cmp edi, eax
jl short loc_4ab858
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 4
loc_4ab88e:
mov al, 1
loc_4ab890:
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
