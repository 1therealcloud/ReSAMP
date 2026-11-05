.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern SubKey:byte
extern ValueName:byte
extern __imp__CloseHandle@4:byte
extern __imp__CreateDirectoryA@8:byte
extern __imp__CreateFileA@28:byte
extern __imp__RegCloseKey@4:byte
extern __imp__RegOpenKeyExA@20:byte
extern __imp__RegQueryValueExA@24:byte
extern aData_1:byte
extern aGallery:byte
extern aGtaSanAndreasU:byte
extern aUserTracks_0:byte
extern unk_874788:byte
extern unk_874790:byte
extern unk_874794:byte
extern unk_874798:byte
extern unk_8747a0:byte
extern unk_8747a4:byte
extern unk_c92168:byte
extern unk_c92268:byte
extern unk_c92368:byte
extern unk_c9236c:byte
public _InitUserDirectories
public loc_745024
public loc_745073
public loc_745076
public loc_745080
public loc_745097
public loc_7450e1
public loc_7450e4
public loc_7450f0
public loc_745107
public loc_745165
public loc_745175
public loc_745180
.text segment byte public use32 'CODE'
_InitUserDirectories:
sub esp, 0Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push 020019h
push 0
push offset SubKey
push 080000001h
mov dword ptr [esp + 014h], 0
call dword ptr ds:[__imp__RegOpenKeyExA@20]
test eax, eax
jne near ptr loc_745180
lea ecx, [esp + 4]
push ecx
push offset unk_c92368
lea edx, [esp + 010h]
push edx
push eax
mov eax, dword ptr [esp + 010h]
push offset ValueName
push eax
mov dword ptr [esp + 01Ch], 0100h
call dword ptr ds:[__imp__RegQueryValueExA@24]
test eax, eax
jne near ptr loc_745175
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push ebx
push ebp
push esi
push edi
push ecx
call dword ptr ds:[__imp__RegCloseKey@4]
mov edi, offset unk_c92368
dec edi
loc_745024:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_745024
push 0
push 02000080h
push 3
push 0
push 1
mov ecx, 7
mov esi, offset aGtaSanAndreasU
push 080000000h
rep movsd
mov esi, dword ptr ds:[__imp__CreateFileA@28]
push offset unk_c92368
call esi
cmp eax, -1
mov ebp, dword ptr ds:[__imp__CloseHandle@4]
mov ebx, dword ptr ds:[__imp__CreateDirectoryA@8]
jne short loc_745073
push 0
push offset unk_c92368
call ebx
jmp short loc_745076
loc_745073:
push eax
call ebp
loc_745076:
xor eax, eax
jmp short loc_745080
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_745080:
mov cl, byte ptr [eax + unk_c92368]
mov byte ptr [eax + unk_c92268], cl
inc eax
test cl, cl
jne short loc_745080
mov edi, offset unk_c92268
dec edi
loc_745097:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_745097
mov edx, dword ptr ds:[aGallery]
mov eax, dword ptr ds:[unk_8747a0]
mov cl, byte ptr ds:[unk_8747a4]
push 0
push 02000080h
push 3
push 0
push 1
mov dword ptr [edi], edx
push 080000000h
mov dword ptr [edi + 4], eax
push offset unk_c92268
mov byte ptr [edi + 8], cl
call esi
cmp eax, -1
jne short loc_7450e1
push 0
push offset unk_c92268
call ebx
jmp short loc_7450e4
loc_7450e1:
push eax
call ebp
loc_7450e4:
xor eax, eax
jmp short loc_7450f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_7450f0:
mov cl, byte ptr [eax + unk_c92368]
mov byte ptr [eax + unk_c92168], cl
inc eax
test cl, cl
jne short loc_7450f0
mov edi, offset unk_c92168
dec edi
loc_745107:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_745107
mov edx, dword ptr ds:[aUserTracks_0]
mov eax, dword ptr ds:[unk_874790]
mov ecx, dword ptr ds:[unk_874794]
push 0
push 02000080h
push 3
mov dword ptr [edi], edx
mov dl, byte ptr ds:[unk_874798]
push 0
push 1
mov dword ptr [edi + 4], eax
push 080000000h
mov dword ptr [edi + 8], ecx
push offset unk_c92168
mov byte ptr [edi + 0Ch], dl
call esi
cmp eax, -1
jne short loc_745165
push 0
push offset unk_c92168
call ebx
pop edi
pop esi
pop ebp
pop ebx
mov eax, offset unk_c92368
add esp, 0Ch
ret
loc_745165:
push eax
call ebp
pop edi
pop esi
pop ebp
pop ebx
mov eax, offset unk_c92368
add esp, 0Ch
ret
loc_745175:
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
push eax
call dword ptr ds:[__imp__RegCloseKey@4]
loc_745180:
mov ecx, dword ptr ds:[aData_1]
mov dl, byte ptr ds:[unk_874788]
mov dword ptr ds:[unk_c92368], ecx
mov byte ptr ds:[unk_c9236c], dl
mov eax, offset unk_c92368
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
