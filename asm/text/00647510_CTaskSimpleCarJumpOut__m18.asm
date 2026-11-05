.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleCarJumpOut__m18
public loc_64752a
public loc_647530
public loc_647556
public loc_64757e
.text segment byte public use32 'CODE'
CTaskSimpleCarJumpOut__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 2
push esi
mov esi, ecx
jne short loc_647530
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_64752a
mov dword ptr [esi + 01Ch], 0C47A0000h
loc_64752a:
mov al, 1
pop esi
ret 0Ch
loc_647530:
cmp eax, 1
push edi
jne short loc_64757e
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_64757e
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 021h
je short loc_647556
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 042h
jne short loc_64757e
loc_647556:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_64757e
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx + 046Ch]
test dh, 1
jne short loc_64757e
mov dword ptr [eax + 01Ch], 0C0000000h
pop edi
mov byte ptr [esi + 8], 1
mov al, 1
pop esi
ret 0Ch
loc_64757e:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
