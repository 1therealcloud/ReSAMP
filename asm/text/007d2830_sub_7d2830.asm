.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7d2830
public loc_7d28be
public loc_7d28da
public loc_7d2938
public loc_7d2961
.text segment byte public use32 'CODE'
sub_7d2830:
mov ecx, dword ptr [esp + 4]
sub esp, 8
test ecx, ecx
push ebx
push ebp
je near ptr loc_7d2961
mov ebp, dword ptr [esp + 018h]
test ebp, ebp
je near ptr loc_7d2961
mov ebx, dword ptr [esp + 020h]
test ebx, ebx
je near ptr loc_7d2961
mov eax, dword ptr [ebp + 0C0h]
push esi
add eax, ebx
push edi
lea eax, [eax + eax*4]
shl eax, 2
push eax
push ecx
call near ptr sub_7debd0
mov edi, eax
mov eax, dword ptr [ebp + 0C0h]
mov esi, dword ptr [ebp + 0BCh]
mov dword ptr [esp + 01Ch], edi
lea ecx, [eax + eax*4]
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 0BCh]
mov ecx, dword ptr [esp + 024h]
push eax
push ecx
call near ptr sub_7dec70
xor eax, eax
add esp, 010h
cmp ebx, eax
mov dword ptr [ebp + 0BCh], eax
mov dword ptr [esp + 010h], eax
jle short loc_7d2938
mov ebx, dword ptr [esp + 024h]
loc_7d28be:
mov eax, dword ptr [ebp + 0C0h]
mov edx, dword ptr [esp + 010h]
add eax, edx
lea edx, [eax + eax*4]
mov eax, dword ptr [esp + 014h]
lea ebp, [eax + edx*4]
mov eax, ebx
mov edx, ebp
sub edx, ebx
loc_7d28da:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_7d28da
mov ecx, dword ptr [ebx + 0Ch]
mov edx, dword ptr [esp + 01Ch]
push ecx
push edx
call near ptr sub_7debd0
mov dword ptr [ebp + 8], eax
mov ecx, dword ptr [ebx + 0Ch]
mov esi, dword ptr [ebx + 8]
mov edi, eax
mov eax, ecx
mov edx, dword ptr [esp + 024h]
shr ecx, 2
rep movsd
mov ecx, eax
add esp, 8
and ecx, 3
add ebx, 014h
rep movsb
mov ecx, dword ptr [ebx - 8]
mov dword ptr [ebp + 0Ch], ecx
mov al, byte ptr [edx + 068h]
mov ecx, dword ptr [esp + 028h]
mov byte ptr [ebp + 010h], al
mov eax, dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl short loc_7d28be
mov ebx, ecx
loc_7d2938:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ebp + 0B8h]
mov dword ptr [ebp + 0BCh], ecx
mov ecx, dword ptr [ebp + 0C0h]
add ecx, ebx
or ah, 2
pop edi
mov dword ptr [ebp + 0C0h], ecx
mov dword ptr [ebp + 0B8h], eax
pop esi
loc_7d2961:
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
