.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CloseHandle:byte
extern __imp_CreateMutexA:byte
extern __imp_FreeLibrary:byte
extern __imp_GetCurrentProcessId:byte
extern __imp_GetLastError:byte
extern __imp_GetProcAddress:byte
extern __imp_ReleaseMutex:byte
extern __imp_WaitForSingleObject:byte
extern __imp_wsprintfA:byte
extern aQtmlinittermmu:byte
extern aQuicktime_qts:byte
extern aThequicktimedi:byte
extern a_callcompone_0:byte
extern a_callcomponent:byte
extern sub_8194b0:near
extern sub_8194d0:near
extern sub_819700:near
extern sub_81dae0:near
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
extern unk_8e2a10:byte
extern unk_8e2a14:byte
extern unk_c9abd8:byte
extern unk_c9abdc:byte
public quickTimeShit1
public loc_819600
public loc_819614
public loc_819637
public loc_8196a4
public loc_8196a9
public loc_8196c3
public loc_8196e1
public loc_8196f3
.text segment byte public use32 'CODE'
quickTimeShit1:
sub esp, 0100h
push esi
push edi
xor esi, esi
call dword ptr ds:[__imp_GetCurrentProcessId]
push eax
lea eax, [esp + 0Ch]
push offset aQtmlinittermmu
push eax
call dword ptr ds:[__imp_wsprintfA]
add esp, 0Ch
lea ecx, [esp + 8]
push ecx
push esi
push esi
call dword ptr ds:[__imp_CreateMutexA]
mov edi, eax
test edi, edi
je short loc_819600
push -1
push edi
call dword ptr ds:[__imp_WaitForSingleObject]
loc_819600:
mov eax, dword ptr ds:[unk_c9abd8]
test eax, eax
jle short loc_819614
inc eax
mov dword ptr ds:[unk_c9abd8], eax
jmp near ptr loc_8196e1
loc_819614:
push offset aQuicktime_qts
call near ptr sub_81dae0
add esp, 4
mov dword ptr ds:[unk_c9abdc], eax
test eax, eax
jne short loc_819637
call dword ptr ds:[__imp_GetLastError]
mov esi, 0FFFFF7D3h
jmp short loc_8196a9
loc_819637:
mov esi, dword ptr ds:[__imp_GetProcAddress]
push offset a_callcomponent
push eax
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a14], eax
je short loc_8196a4
mov edx, dword ptr ds:[unk_c9abdc]
push offset a_callcompone_0
push edx
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a10], eax
je short loc_8196a4
mov eax, dword ptr ds:[unk_c9abdc]
push offset aThequicktimedi
push eax
call esi
test eax, eax
mov dword ptr ds:[unk_8e2a0c], eax
je short loc_8196a4
mov ecx, dword ptr [esp + 010Ch]
mov dword ptr ds:[unk_8e2a08], 0
push ecx
call near ptr sub_8194b0
mov esi, eax
add esp, 4
test si, si
jne short loc_8196a9
inc dword ptr ds:[unk_c9abd8]
jmp short loc_8196e1
loc_8196a4:
mov esi, 0FFFFF7D2h
loc_8196a9:
mov eax, dword ptr ds:[unk_c9abdc]
test eax, eax
je short loc_8196c3
push eax
call dword ptr ds:[__imp_FreeLibrary]
mov dword ptr ds:[unk_c9abdc], 0
loc_8196c3:
mov eax, offset sub_8194d0
mov dword ptr ds:[unk_8e2a08], offset sub_819700
mov dword ptr ds:[unk_8e2a10], eax
mov dword ptr ds:[unk_8e2a14], eax
mov dword ptr ds:[unk_8e2a0c], eax
loc_8196e1:
test edi, edi
je short loc_8196f3
push edi
call dword ptr ds:[__imp_ReleaseMutex]
push edi
call dword ptr ds:[__imp_CloseHandle]
loc_8196f3:
mov ax, si
pop edi
pop esi
add esp, 0100h
ret
db 090h
.text ends
end
