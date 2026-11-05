.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AppClassName:byte
extern RsGlobal:byte
extern __imp__CreateEventA@16:byte
extern __imp__FindWindowA@8:byte
extern __imp__GetLastError@0:byte
extern __imp__SetForegroundWindow@4:byte
extern unk_c17054:byte
public _isAlreadyRunning
public loc_746924
public loc_746938
.text segment byte public use32 'CODE'
_isAlreadyRunning:
mov eax, dword ptr ds:[AppClassName]
push eax
push 1
push 0
push 0
call dword ptr ds:[__imp__CreateEventA@16]
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 0B7h
jne short loc_746938
mov ecx, dword ptr ds:[RsGlobal]
mov edx, dword ptr ds:[AppClassName]
push ecx
push edx
call dword ptr ds:[__imp__FindWindowA@8]
test eax, eax
je short loc_746924
push eax
call dword ptr ds:[__imp__SetForegroundWindow@4]
mov eax, 1
ret
loc_746924:
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
push ecx
call dword ptr ds:[__imp__SetForegroundWindow@4]
mov eax, 1
ret
loc_746938:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
