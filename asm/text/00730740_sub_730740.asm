.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87e48:byte
extern unk_c87e58:byte
extern unk_c87fd4:byte
extern unk_c87fd8:byte
extern unk_c87fdc:byte
extern unk_c87fe4:byte
public sub_730740
public loc_730750
public loc_730785
public loc_730790
public loc_7307d0
public loc_7307d1
public loc_7307df
public loc_7307e9
public loc_7307ea
.text segment byte public use32 'CODE'
sub_730740:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor edi, edi
test esi, esi
je near ptr loc_7307ea
loc_730750:
mov eax, dword ptr ds:[unk_c87fd8]
test eax, eax
je short loc_730785
mov ecx, dword ptr ds:[unk_c87fd4]
dec ecx
dec eax
mov dword ptr ds:[unk_c87fd4], ecx
mov ecx, dword ptr ds:[unk_c87fdc]
mov dword ptr ds:[unk_c87fd8], eax
mov eax, dword ptr [ecx + eax*4]
test eax, eax
je short loc_730785
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
dec esi
jne short loc_730750
pop edi
pop esi
ret
loc_730785:
test esi, esi
je short loc_7307ea
mov edx, dword ptr ds:[unk_c87fe4]
push ebx
loc_730790:
cmp edi, 010h
jge short loc_7307e9
lea eax, [edx + edx*2]
mov ecx, dword ptr [eax*8 + unk_c87e58]
test ecx, ecx
lea eax, [eax*8 + unk_c87e48]
je short loc_7307d0
mov ebx, dword ptr [eax + 0Ch]
dec ebx
dec ecx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 010h], ecx
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je short loc_7307d0
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov edx, dword ptr ds:[unk_c87fe4]
xor edi, edi
dec esi
jmp short loc_7307d1
loc_7307d0:
inc edi
loc_7307d1:
inc edx
and edx, 08000000Fh
jns short loc_7307df
dec edx
or edx, 0FFFFFFF0h
inc edx
loc_7307df:
test esi, esi
mov dword ptr ds:[unk_c87fe4], edx
jne short loc_730790
loc_7307e9:
pop ebx
loc_7307ea:
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
