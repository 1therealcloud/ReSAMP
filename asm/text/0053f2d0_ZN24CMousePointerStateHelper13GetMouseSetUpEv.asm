.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DInput_InitMouseDevice:near
extern _isCurrentModeFullscreen:near
extern unk_ba67a4:byte
extern unk_c17054:byte
public _ZN24CMousePointerStateHelper13GetMouseSetUpEv
public loc_53f324
public loc_53f33b
public loc_53f365
public loc_53f36a
public loc_53f36f
public loc_53f374
public loc_53f385
public loc_53f3a0
.text segment byte public use32 'CODE'
_ZN24CMousePointerStateHelper13GetMouseSetUpEv:
sub esp, 044h
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax + 01Ch]
push ebx
xor ebx, ebx
cmp ecx, ebx
mov byte ptr [esp + 8], bl
mov byte ptr [esp + 9], bl
mov byte ptr [esp + 0Ah], bl
mov byte ptr [esp + 0Bh], bl
mov byte ptr [esp + 0Ch], bl
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov byte ptr [esp + 0Dh], bl
mov byte ptr [esp + 0Eh], bl
jne short loc_53f33b
cmp byte ptr ds:[unk_ba67a4], bl
mov byte ptr [esp + 4], bl
jne short loc_53f324
call near ptr _isCurrentModeFullscreen
test al, al
je short loc_53f324
mov byte ptr [esp + 4], 1
loc_53f324:
mov eax, dword ptr [esp + 4]
push eax
call near ptr DInput_InitMouseDevice
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax + 01Ch]
add esp, 4
cmp ecx, ebx
loc_53f33b:
pop ebx
db 074h,047h ; je 0x53f385
mov dword ptr [esp + 018h], 02Ch
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax]
lea edx, [esp + 018h]
push edx
push eax
call dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 028h]
dec eax
cmp eax, 7
db 077h,016h ; ja 0x53f374
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x53f3a0]
dd offset loc_53f3a0
loc_53f365:
mov byte ptr [esp + 6], 1
loc_53f36a:
mov byte ptr [esp + 5], 1
loc_53f36f:
mov byte ptr [esp + 4], 1
loc_53f374:
cmp dword ptr [esp + 024h], 3
jne short loc_53f385
mov byte ptr [esp + 7], 1
mov byte ptr [esp + 8], 1
loc_53f385:
mov eax, dword ptr [esp + 048h]
push esi
push edi
mov ecx, 5
lea esi, [esp + 0Ch]
mov edi, eax
rep movsd
pop edi
pop esi
add esp, 044h
ret 4
loc_53f3a0:
dd offset loc_53f36f
dd offset loc_53f36a
dd offset loc_53f365
dd offset loc_53f365
dd offset loc_53f365
dd offset loc_53f365
dd offset loc_53f365
dd offset loc_53f365
.text ends
end
