.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
public CPathFind__FindNthNodeClosestToCoors
public loc_44f8e3
public loc_44f904
public loc_44f908
public loc_44f920
public loc_44f932
public loc_44f960
public loc_44f9a7
public loc_44f9d9
public loc_44fa19
.text segment byte public use32 'CODE'
CPathFind__FindNthNodeClosestToCoors:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 034h]
push esi
push edi
mov edi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 010h], ecx
lea esi, [ecx + 010C4h]
mov dword ptr [esp + 014h], 048h
mov bl, 0FDh
loc_44f8e3:
mov eax, dword ptr [esi - 08C0h]
test eax, eax
je short loc_44f932
movzx eax, byte ptr [esp + 02Ch]
sub eax, 0
je short loc_44f904
dec eax
jne short loc_44f908
mov edi, dword ptr [esi]
mov ebp, dword ptr [esi - 0120h]
jmp short loc_44f908
loc_44f904:
mov ebp, dword ptr [esi]
xor edi, edi
loc_44f908:
cmp edi, ebp
jge short loc_44f932
mov ecx, edi
mov edx, ebp
imul ecx, ecx, 01Ch
sub edx, edi
jmp short loc_44f920
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_44f920:
mov eax, dword ptr [esi - 08C0h]
and byte ptr [eax + ecx*1 + 019h], bl
add eax, ecx
add ecx, 01Ch
dec edx
jne short loc_44f920
loc_44f932:
mov eax, dword ptr [esp + 014h]
add esi, 4
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_44f8e3
mov eax, dword ptr [esp + 03Ch]
test eax, eax
mov esi, dword ptr [esp + 030h]
mov edi, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 020h]
jle near ptr loc_44f9d9
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_44f960:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 034h]
push 1
push edx
push eax
push esi
push ecx
mov ecx, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
lea eax, [esp + 048h]
mov dword ptr [edx + 4], ebp
push eax
mov dword ptr [edx + 8], edi
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov ecx, dword ptr [esp + 048h]
test ecx, ecx
mov eax, dword ptr [eax]
mov dword ptr [esp + 030h], eax
je short loc_44f9a7
mov dword ptr [ecx], eax
loc_44f9a7:
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_44fa19
mov edx, dword ptr [esp + 030h]
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, ax
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + ecx*4 + 0804h]
lea eax, [ecx + edx*1 + 019h]
or byte ptr [eax], 2
mov eax, dword ptr [esp + 03Ch]
dec eax
test eax, eax
mov dword ptr [esp + 03Ch], eax
jg short loc_44f960
loc_44f9d9:
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 034h]
push 0
push edx
mov edx, dword ptr [esp + 034h]
push 1
push eax
push ecx
mov ecx, dword ptr [esp + 024h]
push esi
mov esi, dword ptr [esp + 034h]
push edx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebp
push esi
mov dword ptr [eax + 8], edi
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 030h
loc_44fa19:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
mov dword ptr [ecx], eax
mov eax, ecx
pop ebx
add esp, 8
ret 030h
db 090h,090h,090h,090h,090h
.text ends
end
