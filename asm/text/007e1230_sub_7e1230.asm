.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ea1c0:near
public sub_7e1230
public loc_7e1258
public loc_7e1271
.text segment byte public use32 'CODE'
sub_7e1230:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_7e1271
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_7e1271
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_7e1271
mov eax, dword ptr [eax + 014h]
test eax, eax
je short loc_7e1258
push esi
push eax
call near ptr sub_7ea1c0
add esp, 8
loc_7e1258:
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 028h]
push eax
push ecx
call dword ptr [esi + 024h]
add esp, 8
mov dword ptr [esi + 01Ch], 0
xor eax, eax
pop esi
ret
loc_7e1271:
mov eax, 0FFFFFFFEh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
