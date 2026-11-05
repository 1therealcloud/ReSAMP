.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d0ae0:near
extern sub_7d3010:near
extern sub_7deb80:near
extern sub_7dec70:near
public sub_7d0a40
public loc_7d0a56
public loc_7d0aa0
public loc_7d0ab3
public loc_7d0ad5
.text segment byte public use32 'CODE'
sub_7d0a40:
mov eax, dword ptr [esp + 4]
push ebx
push esi
xor esi, esi
xor ebx, ebx
test eax, eax
je short loc_7d0a56
mov esi, dword ptr [eax]
mov ebx, dword ptr [esi + 01F0h]
loc_7d0a56:
push ebp
mov ebp, dword ptr [esp + 014h]
test ebp, ebp
push edi
je short loc_7d0ab3
mov edi, dword ptr [ebp]
test edi, edi
je short loc_7d0ab3
push -1
push 07FFFh
push edi
push esi
call near ptr sub_7d3010
mov eax, dword ptr [esi + 01D0h]
add esp, 010h
test eax, eax
je short loc_7d0aa0
mov eax, dword ptr [esi + 01D4h]
push eax
push esi
call near ptr sub_7dec70
add esp, 8
xor eax, eax
mov dword ptr [esi + 01D4h], eax
mov dword ptr [esi + 01D0h], eax
loc_7d0aa0:
push 0
push ebx
push edi
call near ptr sub_7deb80
add esp, 0Ch
mov dword ptr [ebp], 0
loc_7d0ab3:
test esi, esi
pop edi
pop ebp
je short loc_7d0ad5
push esi
call near ptr sub_7d0ae0
push 0
push ebx
push esi
call near ptr sub_7deb80
mov ecx, dword ptr [esp + 01Ch]
add esp, 010h
mov dword ptr [ecx], 0
loc_7d0ad5:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
