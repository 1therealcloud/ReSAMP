.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetProcAddress@8:byte
extern aThequicktimedi:byte
extern a_callcompone_0:byte
extern a_callcomponent:byte
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
extern unk_8e2a10:byte
extern unk_8e2a14:byte
extern unk_c9abdc:byte
public sub_819700
public loc_819723
public loc_819740
public loc_81975d
.text segment byte public use32 'CODE'
sub_819700:
mov eax, dword ptr ds:[unk_c9abdc]
push esi
mov esi, dword ptr ds:[__imp__GetProcAddress@8]
push offset a_callcomponent
push eax
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a14], eax
jne short loc_819723
mov ax, 0F7D2h
pop esi
ret
loc_819723:
mov ecx, dword ptr ds:[unk_c9abdc]
push offset a_callcompone_0
push ecx
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a10], eax
jne short loc_819740
mov ax, 0F7D2h
pop esi
ret
loc_819740:
mov edx, dword ptr ds:[unk_c9abdc]
push offset aThequicktimedi
push edx
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a0c], eax
jne short loc_81975d
mov ax, 0F7D2h
pop esi
ret
loc_81975d:
mov dword ptr ds:[unk_8e2a08], 0
xor ax, ax
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
