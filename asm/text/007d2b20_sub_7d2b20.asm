.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3010:near
public sub_7d2b20
public loc_7d2b52
public loc_7d2b66
.text segment byte public use32 'CODE'
sub_7d2b20:
mov ecx, dword ptr [esp + 4]
push esi
test ecx, ecx
je short loc_7d2b66
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_7d2b66
mov eax, dword ptr [esi + 0F8h]
push edi
mov edi, dword ptr [esp + 014h]
test eax, eax
je short loc_7d2b52
cmp eax, edi
je short loc_7d2b52
push 0
push 040h
push esi
push ecx
call near ptr sub_7d3010
add esp, 010h
loc_7d2b52:
mov dword ptr [esi + 0F8h], edi
test edi, edi
pop edi
je short loc_7d2b66
mov eax, dword ptr [esi + 8]
or ah, 080h
mov dword ptr [esi + 8], eax
loc_7d2b66:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
