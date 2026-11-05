.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4b8b90
public loc_4b8bb2
public loc_4b8bb9
public loc_4b8bce
public loc_4b8be0
public loc_4b8be2
.text segment byte public use32 'CODE'
sub_4b8b90:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
cmp edi, -1
mov esi, ecx
jne short loc_4b8bb9
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_4b8bb2
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_4b8bb2
pop edi
xor al, al
pop esi
ret 4
loc_4b8bb2:
pop edi
mov al, 1
pop esi
ret 4
loc_4b8bb9:
mov ecx, dword ptr [esi + 4]
push ebx
xor bl, bl
test ecx, ecx
je short loc_4b8bce
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
cmp eax, edi
jne short loc_4b8bce
mov bl, 1
loc_4b8bce:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_4b8be0
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
cmp eax, edi
mov al, 1
je short loc_4b8be2
loc_4b8be0:
mov al, bl
loc_4b8be2:
pop ebx
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
