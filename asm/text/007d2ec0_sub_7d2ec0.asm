.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3010:near
extern sub_7deb80:near
extern sub_7dec70:near
public sub_7d2ec0
public loc_7d2f10
public loc_7d2f3a
.text segment byte public use32 'CODE'
sub_7d2ec0:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
xor edi, edi
cmp ebp, edi
je short loc_7d2f3a
mov ebx, dword ptr [ebp]
cmp ebx, edi
je short loc_7d2f3a
push esi
mov esi, dword ptr [esp + 014h]
push -1
push 07FFFh
push ebx
push esi
call near ptr sub_7d3010
mov eax, dword ptr [esi + 01D0h]
add esp, 010h
cmp eax, edi
je short loc_7d2f10
mov eax, dword ptr [esi + 01D4h]
push eax
push esi
call near ptr sub_7dec70
add esp, 8
mov dword ptr [esi + 01D4h], edi
mov dword ptr [esi + 01D0h], edi
loc_7d2f10:
mov ecx, 048h
xor eax, eax
mov edi, ebx
rep stosd
mov ecx, dword ptr [esi + 01E8h]
mov edx, dword ptr [esi + 01F0h]
push ecx
push edx
push ebx
call near ptr sub_7deb80
add esp, 0Ch
mov dword ptr [ebp], 0
pop esi
loc_7d2f3a:
pop edi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
