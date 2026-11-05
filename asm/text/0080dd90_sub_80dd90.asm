.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __imp__GetVersionExA@4:byte
extern aD_D:byte
extern aMicrosoftWindows2000:byte
extern aMicrosoftWindows95:byte
extern aMicrosoftWindows98:byte
extern aMicrosoftWindowsMill:byte
extern aMicrosoftWindowsNt:byte
extern aMicrosoftWindowsXp:byte
extern aMicrosoftWindows_net:byte
extern aOsr2:byte
extern aSe:byte
extern aServicePackD:byte
extern aServicePackD_D:byte
public sub_80dd90
public loc_80dde8
public loc_80de13
public loc_80de2b
public loc_80de43
public loc_80de4d
public loc_80de5a
public loc_80de85
public loc_80ded9
public loc_80defe
public loc_80df34
public loc_80df3b
public loc_80df83
public loc_80df8d
public loc_80df9c
.text segment byte public use32 'CODE'
sub_80dd90:
sub esp, 09Ch
push ebx
push esi
mov esi, dword ptr [esp + 0A8h]
push edi
mov ecx, 027h
xor eax, eax
lea edi, [esp + 0Ch]
mov byte ptr [esi], 0
rep stosd
mov edi, dword ptr ds:[__imp__GetVersionExA@4]
lea eax, [esp + 0Ch]
push eax
mov dword ptr [esp + 010h], 09Ch
call edi
mov ebx, eax
test ebx, ebx
jne short loc_80dde8
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 0Ch], 094h
push ecx
call edi
test eax, eax
jne short loc_80dde8
pop edi
pop esi
pop ebx
add esp, 09Ch
ret
loc_80dde8:
mov eax, dword ptr [esp + 01Ch]
dec eax
je near ptr loc_80defe
dec eax
jne near ptr loc_80df9c
mov eax, dword ptr [esp + 010h]
cmp eax, 5
jne short loc_80de43
mov eax, dword ptr [esp + 014h]
cmp eax, 2
jne short loc_80de13
push offset aMicrosoftWindows_net
jmp short loc_80de4d
loc_80de13:
cmp eax, 1
jne short loc_80de2b
mov eax, dword ptr ds:[_RwEngineInstance]
push offset aMicrosoftWindowsXp
push esi
call dword ptr [eax + 0F0h]
jmp short loc_80de5a
loc_80de2b:
test eax, eax
jne short loc_80de85
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset aMicrosoftWindows2000
push esi
call dword ptr [ecx + 0F0h]
jmp short loc_80de5a
loc_80de43:
cmp eax, 4
ja short loc_80de85
push offset aMicrosoftWindowsNt
loc_80de4d:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0F0h]
loc_80de5a:
add esi, eax
mov eax, dword ptr [esp + 018h]
add esp, 8
cmp eax, 4
ja short loc_80de85
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push eax
push offset aD_D
push esi
call dword ptr [edx + 0F0h]
add esp, 010h
add esi, eax
loc_80de85:
test ebx, ebx
je near ptr loc_80df9c
mov eax, dword ptr [esp + 0A0h]
test ax, ax
je near ptr loc_80df9c
mov ecx, dword ptr [esp + 0A2h]
and eax, 0FFFFh
test cx, cx
je short loc_80ded9
and ecx, 0FFFFh
push ecx
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push offset aServicePackD_D
push esi
call dword ptr [eax + 0F0h]
add esp, 010h
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 09Ch
ret
loc_80ded9:
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push offset aServicePackD
push esi
call dword ptr [ecx + 0F0h]
add esp, 0Ch
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 09Ch
ret
loc_80defe:
cmp dword ptr [esp + 010h], 4
jne near ptr loc_80df9c
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_80df3b
mov edx, dword ptr ds:[_RwEngineInstance]
push offset aMicrosoftWindows95
push esi
call dword ptr [edx + 0F0h]
add esi, eax
mov al, byte ptr [esp + 029h]
add esp, 8
cmp al, 043h
je short loc_80df34
cmp al, 042h
jne short loc_80df9c
loc_80df34:
push offset aOsr2
jmp short loc_80df8d
loc_80df3b:
cmp eax, 0Ah
jne short loc_80df83
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset aMicrosoftWindows98
push esi
call dword ptr [ecx + 0F0h]
add esi, eax
mov al, byte ptr [esp + 029h]
add esp, 8
cmp al, 041h
jne short loc_80df9c
mov edx, dword ptr ds:[_RwEngineInstance]
push offset aSe
push esi
call dword ptr [edx + 0F0h]
add esp, 8
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 09Ch
ret
loc_80df83:
cmp eax, 05Ah
jne short loc_80df9c
push offset aMicrosoftWindowsMill
loc_80df8d:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0F0h]
add esp, 8
loc_80df9c:
pop edi
pop esi
mov eax, 1
pop ebx
add esp, 09Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
