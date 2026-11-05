.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GcurSelVM:byte
extern __imp__EndDialog@8:byte
extern __imp__GetDlgItem@8:byte
extern __imp__SendMessageA@16:byte
extern sub_745cc0:near
extern sub_745dc0:near
public DialogFunc
public loc_745eb1
public loc_745ef7
public loc_745f01
public loc_745f3d
public loc_745f47
public loc_745f62
public loc_745f6c
public loc_745f87
.text segment byte public use32 'CODE'
DialogFunc:
mov eax, dword ptr [esp + 8]
sub eax, 0110h
push esi
push edi
je near ptr loc_745f6c
dec eax
jne near ptr loc_745f87
mov eax, dword ptr [esp + 014h]
movzx ecx, ax
cmp ecx, 03E9h
jg near ptr loc_745f47
je near ptr loc_745f01
dec ecx
je short loc_745eb1
sub ecx, 03E7h
jne near ptr loc_745f87
mov ecx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 0Ch]
push ecx
push eax
push 0111h
call near ptr sub_745dc0
add esp, 0Ch
pop edi
mov eax, 1
pop esi
ret 010h
loc_745eb1:
shr eax, 010h
test eax, eax
jne short loc_745ef7
mov edi, dword ptr [esp + 0Ch]
push ebx
push 03E9h
push edi
call dword ptr ds:[__imp__GetDlgItem@8]
mov ebx, dword ptr ds:[__imp__SendMessageA@16]
push 0
push 0
mov esi, eax
push 0147h
push esi
call ebx
push 0
push eax
push 0150h
push esi
call ebx
push 1
push edi
mov dword ptr ds:[GcurSelVM], eax
call dword ptr ds:[__imp__EndDialog@8]
pop ebx
loc_745ef7:
pop edi
mov eax, 1
pop esi
ret 010h
loc_745f01:
shr eax, 010h
cmp eax, 1
jne short loc_745f3d
mov edx, dword ptr [esp + 0Ch]
push 03E9h
push edx
call dword ptr ds:[__imp__GetDlgItem@8]
mov edi, dword ptr ds:[__imp__SendMessageA@16]
push 0
push 0
mov esi, eax
push 0147h
push esi
call edi
push 0
push eax
push 0150h
push esi
call edi
mov dword ptr ds:[GcurSelVM], eax
loc_745f3d:
pop edi
mov eax, 1
pop esi
ret 010h
loc_745f47:
cmp ecx, 03EAh
jne short loc_745f87
shr eax, 010h
test eax, eax
jne short loc_745f62
push eax
mov eax, dword ptr [esp + 010h]
push eax
call dword ptr ds:[__imp__EndDialog@8]
loc_745f62:
pop edi
mov eax, 1
pop esi
ret 010h
loc_745f6c:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 0Ch]
push ecx
push edx
push 0110h
call near ptr sub_745cc0
add esp, 0Ch
loc_745f87:
pop edi
xor eax, eax
pop esi
ret 010h
db 090h,090h
.text ends
end
