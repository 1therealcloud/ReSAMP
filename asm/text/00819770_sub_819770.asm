.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CloseHandle@4:byte
extern __imp__CreateMutexA@12:byte
extern __imp__FreeLibrary@4:byte
extern __imp__GetCurrentProcessId@0:byte
extern __imp__ReleaseMutex@4:byte
extern __imp__WaitForSingleObject@8:byte
extern __imp__wsprintfA:byte
extern aQtmlinittermmu:byte
extern sub_8194c0:near
extern sub_8194d0:near
extern sub_819700:near
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
extern unk_8e2a10:byte
extern unk_8e2a14:byte
extern unk_c9abd8:byte
extern unk_c9abdc:byte
public sub_819770
public loc_8197af
public loc_8197c4
public loc_8197fe
public loc_819810
.text segment byte public use32 'CODE'
sub_819770:
sub esp, 0100h
push esi
call dword ptr ds:[__imp__GetCurrentProcessId@0]
push eax
lea eax, [esp + 8]
push offset aQtmlinittermmu
push eax
call dword ptr ds:[__imp__wsprintfA]
add esp, 0Ch
lea ecx, [esp + 4]
push ecx
push 0
push 0
call dword ptr ds:[__imp__CreateMutexA@12]
mov esi, eax
test esi, esi
je short loc_8197af
push -1
push esi
call dword ptr ds:[__imp__WaitForSingleObject@8]
loc_8197af:
mov eax, dword ptr ds:[unk_c9abd8]
test eax, eax
jg short loc_8197c4
mov dword ptr ds:[unk_c9abd8], 0
jmp short loc_8197fe
loc_8197c4:
dec eax
test eax, eax
mov dword ptr ds:[unk_c9abd8], eax
jg short loc_8197fe
call near ptr sub_8194c0
mov edx, dword ptr ds:[unk_c9abdc]
mov eax, offset sub_8194d0
push edx
mov dword ptr ds:[unk_8e2a08], offset sub_819700
mov dword ptr ds:[unk_8e2a10], eax
mov dword ptr ds:[unk_8e2a14], eax
mov dword ptr ds:[unk_8e2a0c], eax
call dword ptr ds:[__imp__FreeLibrary@4]
loc_8197fe:
test esi, esi
je short loc_819810
push esi
call dword ptr ds:[__imp__ReleaseMutex@4]
push esi
call dword ptr ds:[__imp__CloseHandle@4]
loc_819810:
pop esi
add esp, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
