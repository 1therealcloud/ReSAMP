.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d2ca0
public loc_7d2cd9
public loc_7d2ce8
public loc_7d2cf3
public loc_7d2d02
public loc_7d2d1c
.text segment byte public use32 'CODE'
sub_7d2ca0:
sub esp, 8
mov ecx, dword ptr [esp + 014h]
mov al, 0Ah
cmp ecx, 8
db 0C6h,044h,024h,00h,089h ; mov byte ptr [esp], 0x89
mov byte ptr [esp + 1], 050h
mov byte ptr [esp + 2], 04Eh
mov byte ptr [esp + 3], 047h
mov byte ptr [esp + 4], 0Dh
mov byte ptr [esp + 5], al
mov byte ptr [esp + 6], 01Ah
mov byte ptr [esp + 7], al
jbe short loc_7d2ce8
mov ecx, 8
loc_7d2cd9:
mov eax, dword ptr [esp + 010h]
cmp eax, 7
jbe short loc_7d2cf3
xor eax, eax
add esp, 8
ret
loc_7d2ce8:
cmp ecx, 1
jae short loc_7d2cd9
xor eax, eax
add esp, 8
ret
loc_7d2cf3:
lea edx, [eax + ecx*1]
cmp edx, 8
jbe short loc_7d2d02
mov ecx, 8
sub ecx, eax
loc_7d2d02:
mov edx, dword ptr [esp + 0Ch]
push esi
push edi
lea edi, [esp + eax*1 + 8]
lea esi, [edx + eax*1]
xor eax, eax
repe cmpsb
pop edi
pop esi
je short loc_7d2d1c
sbb eax, eax
sbb eax, -1
loc_7d2d1c:
add esp, 8
ret
.text ends
end
