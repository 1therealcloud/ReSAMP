.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87c60:byte
extern unk_c87c68:byte
extern unk_c87fe0:byte
public sub_7305e0
public loc_730600
public loc_730641
public loc_730642
public loc_730652
public loc_730654
.text segment byte public use32 'CODE'
sub_7305e0:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor edi, edi
test esi, esi
je short loc_730654
mov edx, dword ptr ds:[unk_c87fe0]
push ebx
mov ebx, dword ptr ds:[unk_c87c60]
push ebp
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_730600:
cmp edi, ebx
jge short loc_730652
mov eax, edx
imul eax, eax, 01Ch
add eax, offset unk_c87c68
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_730641
mov ebp, dword ptr [eax + 010h]
dec ebp
dec ecx
mov dword ptr [eax + 010h], ebp
mov dword ptr [eax + 014h], ecx
mov eax, dword ptr [eax + 018h]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je short loc_730641
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov ebx, dword ptr ds:[unk_c87c60]
mov edx, dword ptr ds:[unk_c87fe0]
xor edi, edi
dec esi
jmp short loc_730642
loc_730641:
inc edi
loc_730642:
lea eax, [edx + 1]
cdq
idiv ebx
test esi, esi
mov dword ptr ds:[unk_c87fe0], edx
jne short loc_730600
loc_730652:
pop ebp
pop ebx
loc_730654:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
