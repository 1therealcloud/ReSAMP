.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
public sub_44fa30
public loc_44fa50
public loc_44fa71
public loc_44fa75
public loc_44fa90
public loc_44faa5
public loc_44fae0
public loc_44fb58
.text segment byte public use32 'CODE'
sub_44fa30:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
mov ebx, ecx
push edi
mov edi, dword ptr [esp + 024h]
lea esi, [ebx + 010C4h]
mov dword ptr [esp + 010h], 048h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_44fa50:
mov eax, dword ptr [esi - 08C0h]
test eax, eax
je short loc_44faa5
movzx eax, byte ptr [esp + 024h]
sub eax, 0
je short loc_44fa71
dec eax
jne short loc_44fa75
mov edi, dword ptr [esi]
mov ebp, dword ptr [esi - 0120h]
jmp short loc_44fa75
loc_44fa71:
mov ebp, dword ptr [esi]
xor edi, edi
loc_44fa75:
cmp edi, ebp
jge short loc_44faa5
mov ecx, edi
mov edx, ebp
imul ecx, ecx, 01Ch
sub edx, edi
jmp short loc_44fa90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
jmp short loc_44fa90
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_44fa90:
mov eax, dword ptr [esi - 08C0h]
and byte ptr [eax + ecx*1 + 019h], 0FDh
lea eax, [eax + ecx*1 + 019h]
add ecx, 01Ch
dec edx
jne short loc_44fa90
loc_44faa5:
mov eax, dword ptr [esp + 010h]
add esi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_44fa50
mov eax, dword ptr [esp + 028h]
test eax, eax
mov dword ptr [esp + 028h], eax
jle near ptr loc_44fb58
mov ecx, dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 030h]
mov edi, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], ecx
jmp short loc_44fae0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_44fae0:
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
push edx
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 02Ch]
push 1
push ecx
push edx
mov edx, dword ptr [esp + 02Ch]
push esi
push eax
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], ebp
lea eax, [esp + 038h]
mov dword ptr [ecx + 8], edi
push eax
mov ecx, ebx
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, dword ptr [eax]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov dword ptr [esp + 030h], eax
je short loc_44fb58
mov edx, eax
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, ax
mov ecx, dword ptr [ebx + ecx*4 + 0804h]
lea ecx, [ecx + edx*1 + 019h]
or byte ptr [ecx], 2
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 028h]
dec eax
add ecx, 4
test eax, eax
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], ecx
jg short loc_44fae0
loc_44fb58:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 02Ch
.text ends
end
