.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ea9e0:near
public sub_7e9430
public loc_7e9443
public loc_7e9453
public loc_7e9461
public loc_7e9473
public loc_7e94a8
.text segment byte public use32 'CODE'
sub_7e9430:
mov eax, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
push edi
test eax, eax
je short loc_7e9443
mov ecx, dword ptr [esi + 03Ch]
mov dword ptr [eax], ecx
loc_7e9443:
mov eax, dword ptr [esi]
mov edi, dword ptr [esp + 010h]
cmp eax, 4
je short loc_7e9453
cmp eax, 5
jne short loc_7e9461
loc_7e9453:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 028h]
push edx
push eax
call dword ptr [edi + 024h]
add esp, 8
loc_7e9461:
cmp dword ptr [esi], 6
jne short loc_7e9473
mov ecx, dword ptr [esi + 4]
push edi
push ecx
call near ptr sub_7ea9e0
add esp, 8
loc_7e9473:
mov eax, dword ptr [esi + 028h]
mov dword ptr [esi], 0
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [esi + 038h]
mov dword ptr [esi + 01Ch], 0
test eax, eax
mov dword ptr [esi + 020h], 0
je short loc_7e94a8
push 0
push 0
push 0
call eax
mov dword ptr [esi + 03Ch], eax
add esp, 0Ch
mov dword ptr [edi + 030h], eax
loc_7e94a8:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
