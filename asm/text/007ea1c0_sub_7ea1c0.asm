.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ea9e0:near
public sub_7ea1c0
public loc_7ea1d6
public loc_7ea1e4
public loc_7ea1f6
public loc_7ea21e
.text segment byte public use32 'CODE'
sub_7ea1c0:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esi]
cmp eax, 4
je short loc_7ea1d6
cmp eax, 5
jne short loc_7ea1e4
loc_7ea1d6:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edi + 028h]
push eax
push ecx
call dword ptr [edi + 024h]
add esp, 8
loc_7ea1e4:
cmp dword ptr [esi], 6
jne short loc_7ea1f6
mov edx, dword ptr [esi + 4]
push edi
push edx
call near ptr sub_7ea9e0
add esp, 8
loc_7ea1f6:
mov eax, dword ptr [esi + 028h]
xor ecx, ecx
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [esi + 038h]
mov dword ptr [esi], ecx
cmp eax, ecx
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [esi + 020h], ecx
je short loc_7ea21e
push ecx
push ecx
push ecx
call eax
mov dword ptr [esi + 03Ch], eax
add esp, 0Ch
mov dword ptr [edi + 030h], eax
loc_7ea21e:
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [edi + 028h]
push eax
push ecx
call dword ptr [edi + 024h]
mov edx, dword ptr [esi + 024h]
mov eax, dword ptr [edi + 028h]
push edx
push eax
call dword ptr [edi + 024h]
mov ecx, dword ptr [edi + 028h]
push esi
push ecx
call dword ptr [edi + 024h]
add esp, 018h
xor eax, eax
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
