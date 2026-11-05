.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ab5e0
public loc_4ab5f5
public loc_4ab605
public loc_4ab610
public loc_4ab636
public loc_4ab640
.text segment byte public use32 'CODE'
sub_4ab5e0:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
test ebp, ebp
mov ebx, ecx
jne short loc_4ab5f5
pop ebp
mov al, 1
pop ebx
pop ecx
ret 4
loc_4ab5f5:
mov eax, dword ptr [ebx + 8]
push esi
push edi
xor edi, edi
test eax, eax
jle short loc_4ab636
lea esi, [ebx + 0Ch]
jmp short loc_4ab610
loc_4ab605:
mov ebp, dword ptr [esp + 018h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4ab610:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov edx, dword ptr [ebp]
mov ecx, ebp
mov dword ptr [esp + 010h], eax
call dword ptr [edx + 4]
mov ecx, dword ptr [esp + 010h]
cmp eax, ecx
je short loc_4ab640
mov eax, dword ptr [ebx + 8]
inc edi
add esi, 4
cmp edi, eax
jl short loc_4ab605
loc_4ab636:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
pop ecx
ret 4
loc_4ab640:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
