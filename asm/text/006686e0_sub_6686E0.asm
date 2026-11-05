.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6686E0
public loc_6686fe
public loc_668719
public loc_668730
public loc_668748
public loc_668750
.text segment byte public use32 'CODE'
_sub_6686E0:
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
push edi
mov edi, ecx
jne short loc_6686fe
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
pop edi
pop esi
mov dword ptr [esp + 0Ch], 0
jmp dword ptr [eax + 018h]
loc_6686fe:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
dec eax
cmp eax, 03Bh
db 077h,025h ; ja 0x668730
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x668750]
dd offset loc_668750
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x668748]
dd offset loc_668748
loc_668719:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx]
push esi
push 0
push eax
call dword ptr [edx + 018h]
pop edi
xor al, al
pop esi
ret 0Ch
loc_668730:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
push esi
push eax
mov eax, dword ptr [esp + 014h]
push eax
call dword ptr [edx + 018h]
pop edi
pop esi
ret 0Ch
loc_668748:
dd offset loc_668719
dd offset loc_668730
loc_668750:
db 00h,01h,01h,01h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,090h,090h,090h,090h
.text ends
end
