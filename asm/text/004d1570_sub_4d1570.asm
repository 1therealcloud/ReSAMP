.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d0240:near
extern unk_b4ea0c:byte
public sub_4d1570
public loc_4d1580
public loc_4d1590
public loc_4d15a7
public loc_4d15bf
public loc_4d15c5
public loc_4d15d2
.text segment byte public use32 'CODE'
sub_4d1570:
push edi
mov edi, eax
mov eax, dword ptr [edi + 4]
add edi, 4
test eax, eax
je short loc_4d15d2
push ebx
push ebp
push esi
loc_4d1580:
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
mov ebp, dword ptr [eax + 014h]
jle short loc_4d15c5
xor esi, esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d1590:
mov eax, dword ptr [esp + 014h]
test byte ptr [esi + eax*1], 8
je short loc_4d15a7
mov ecx, dword ptr ds:[unk_b4ea0c]
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_4d15bf
loc_4d15a7:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + esi*1 + 010h]
add ecx, esi
test eax, eax
je short loc_4d15bf
fld dword ptr [ebp + 020h]
push ecx
fstp dword ptr [esp]
call near ptr sub_4d0240
loc_4d15bf:
add esi, 018h
dec ebx
jne short loc_4d1590
loc_4d15c5:
mov eax, dword ptr [edi + 4]
add edi, 4
test eax, eax
jne short loc_4d1580
pop esi
pop ebp
pop ebx
loc_4d15d2:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
