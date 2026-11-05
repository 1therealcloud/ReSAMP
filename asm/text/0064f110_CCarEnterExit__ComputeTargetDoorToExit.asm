.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CCarEnterExit__ComputeTargetDoorToExit
public loc_64f12d
public loc_64f166
public loc_64f16e
public loc_64f186
public loc_64f18b
.text segment byte public use32 'CODE'
CCarEnterExit__ComputeTargetDoorToExit:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 0460h]
push edi
mov edi, dword ptr [esp + 0Ch]
or eax, 0FFFFFFFFh
cmp edx, edi
jne short loc_64f12d
mov eax, 0Ah
pop edi
ret
loc_64f12d:
push esi
mov esi, dword ptr [ecx + 0384h]
movzx edx, byte ptr [esi + 0DEh]
add edx, 058h
cmp edx, 067h
je short loc_64f186
cmp edx, 068h
je short loc_64f186
cmp dword ptr [ecx + 0464h], edi
jne short loc_64f16e
cmp dword ptr [ecx + 0590h], 9
je short loc_64f166
mov eax, dword ptr [esi + 0CCh]
shr eax, 9
test al, 1
je short loc_64f186
loc_64f166:
pop esi
mov eax, 0Bh
pop edi
ret
loc_64f16e:
cmp dword ptr [ecx + 0468h], edi
je short loc_64f166
cmp dword ptr [ecx + 046Ch], edi
jne short loc_64f18b
pop esi
mov eax, 9
pop edi
ret
loc_64f186:
mov eax, 8
loc_64f18b:
pop esi
pop edi
ret
db 090h,090h
.text ends
end
