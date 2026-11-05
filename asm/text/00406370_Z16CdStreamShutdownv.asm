.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CloseHandle@4:byte
extern __imp__LocalFree@4:byte
extern _requestQueue:byte
extern _streamCount:byte
extern _streamSemaphore:byte
extern _streamingInitialized:byte
extern _streamingThread:byte
extern _streams:byte
public _Z16CdStreamShutdownv
public loc_4063b0
public loc_4063ca
public loc_4063cc
.text segment byte public use32 'CODE'
_Z16CdStreamShutdownv:
mov eax, dword ptr ds:[_streamingInitialized]
test eax, eax
push ebp
mov ebp, dword ptr ds:[__imp__LocalFree@4]
je short loc_4063cc
mov eax, dword ptr ds:[_requestQueue]
push ebx
push esi
push eax
call ebp
mov ecx, dword ptr ds:[_streamSemaphore]
mov ebx, dword ptr ds:[__imp__CloseHandle@4]
push ecx
call ebx
mov edx, dword ptr ds:[_streamingThread]
push edx
call ebx
mov eax, dword ptr ds:[_streamCount]
xor esi, esi
test eax, eax
jle short loc_4063ca
push edi
xor edi, edi
loc_4063b0:
mov eax, dword ptr ds:[_streams]
mov ecx, dword ptr [edi + eax*1 + 014h]
push ecx
call ebx
mov eax, dword ptr ds:[_streamCount]
inc esi
add edi, 030h
cmp esi, eax
jl short loc_4063b0
pop edi
loc_4063ca:
pop esi
pop ebx
loc_4063cc:
mov edx, dword ptr ds:[_streams]
push edx
call ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
