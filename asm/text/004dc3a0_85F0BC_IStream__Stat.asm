.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetFileSize@8:byte
extern __imp__GetLastError@0:byte
public _85F0BC_IStream__Stat
public loc_4dc3d9
public loc_4dc3e9
public loc_4dc404
.text segment byte public use32 'CODE'
_85F0BC_IStream__Stat:
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_4dc404
cmp dword ptr [esp + 010h], 1
jne short loc_4dc404
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 4]
push 0
push ecx
call dword ptr ds:[__imp__GetFileSize@8]
mov edx, eax
cmp edx, -1
jne short loc_4dc3e9
mov esi, dword ptr ds:[__imp__GetLastError@0]
call esi
test eax, eax
jg short loc_4dc3d9
call esi
pop esi
ret 0Ch
loc_4dc3d9:
call esi
and eax, 0FFFFh
or eax, 080070000h
pop esi
ret 0Ch
loc_4dc3e9:
push edi
mov edi, esi
mov ecx, 012h
xor eax, eax
rep stosd
pop edi
mov dword ptr [esi + 4], 2
mov dword ptr [esi + 8], edx
pop esi
ret 0Ch
loc_4dc404:
mov eax, 080070057h
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
