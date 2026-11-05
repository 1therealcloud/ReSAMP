.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __ReqAddEntry
public loc_80f4c9
public loc_80f4d5
public loc_80f517
public loc_80f51a
.text segment byte public use32 'CODE'
__ReqAddEntry:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_80f4d5
mov eax, dword ptr [esi + 0Ch]
xor edx, edx
test ecx, ecx
jbe short loc_80f4d5
loc_80f4c9:
cmp dword ptr [eax], edi
je short loc_80f51a
add eax, 024h
inc edx
cmp edx, ecx
jb short loc_80f4c9
loc_80f4d5:
mov eax, dword ptr [esi + 0Ch]
lea edx, [ecx + ecx*8]
inc ecx
lea eax, [eax + edx*4]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esi], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], edi
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 010h], 0
mov dword ptr [eax + 014h], esi
mov dword ptr [eax + 0Ch], 0
mov dword ptr [eax + 018h], 0
mov dword ptr [eax + 01Ch], 0FFFFFFFFh
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 020h], ecx
loc_80f517:
pop edi
pop esi
ret
loc_80f51a:
mov edx, dword ptr [esp + 014h]
mov ecx, 1
cmp edx, ecx
jne short loc_80f517
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
mov dword ptr [eax + 020h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
