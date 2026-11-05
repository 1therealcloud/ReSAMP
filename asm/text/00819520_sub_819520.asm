.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FreeLibrary@4:byte
extern __imp__GetProcAddress@8:byte
extern aQuicktime_qts:byte
extern aThequicktimedi:byte
extern a_callcompone_0:byte
extern a_callcomponent:byte
extern sub_81dae0:near
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
extern unk_8e2a10:byte
extern unk_8e2a14:byte
extern unk_c9abdc:byte
public sub_819520
public loc_819547
public loc_819596
public loc_8195b2
.text segment byte public use32 'CODE'
sub_819520:
mov eax, dword ptr ds:[unk_c9abdc]
push edi
xor edi, edi
test eax, eax
jne short loc_819547
push offset aQuicktime_qts
call near ptr sub_81dae0
add esp, 4
mov dword ptr ds:[unk_c9abdc], eax
test eax, eax
je short loc_8195b2
mov edi, 1
loc_819547:
push esi
mov esi, dword ptr ds:[__imp__GetProcAddress@8]
push offset a_callcomponent
push eax
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a14], eax
je short loc_819596
mov eax, dword ptr ds:[unk_c9abdc]
push offset a_callcompone_0
push eax
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a10], eax
je short loc_819596
mov ecx, dword ptr ds:[unk_c9abdc]
push offset aThequicktimedi
push ecx
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a0c], eax
je short loc_819596
mov dword ptr ds:[unk_8e2a08], 0
loc_819596:
test edi, edi
pop esi
je short loc_8195b2
mov edx, dword ptr ds:[unk_c9abdc]
push edx
call dword ptr ds:[__imp__FreeLibrary@4]
mov dword ptr ds:[unk_c9abdc], 0
loc_8195b2:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
