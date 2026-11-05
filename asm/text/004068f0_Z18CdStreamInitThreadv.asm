.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _StreamReaderThread:near
extern __imp__CreateSemaphoreA@16:byte
extern __imp__CreateThread@24:byte
extern __imp__GetCurrentThread@0:byte
extern __imp__GetThreadPriority@4:byte
extern __imp__LocalAlloc@8:byte
extern __imp__ResumeThread@4:byte
extern __imp__SetLastError@4:byte
extern __imp__SetThreadPriority@8:byte
extern _printf:near
extern _requestQueue:byte
extern _requestQueueHead:byte
extern _requestQueueSize:byte
extern _requestQueueTail:byte
extern _streamCount:byte
extern _streamSemaphore:byte
extern _streamingThread:byte
extern _streamingThreadId:byte
extern _streams:byte
extern aCdvd_stream:byte
extern aSFailedToCre_0:byte
extern aSFailedToCre_1:byte
extern aSFailedToCreat:byte
extern semaphoreName:byte
public _Z18CdStreamInitThreadv
public loc_406910
public loc_406935
public loc_406995
public loc_4069ab
public loc_4069e5
.text segment byte public use32 'CODE'
_Z18CdStreamInitThreadv:
push ebx
push esi
push edi
push 0
call dword ptr ds:[__imp__SetLastError@4]
mov eax, dword ptr ds:[_streamCount]
mov ebx, dword ptr ds:[__imp__CreateSemaphoreA@16]
xor edi, edi
test eax, eax
jle short loc_406935
xor esi, esi
mov edi, edi
loc_406910:
push 0
push 2
push 0
push 0
call ebx
test eax, eax
mov ecx, dword ptr ds:[_streams]
mov dword ptr [esi + ecx*1 + 014h], eax
je short loc_406995
mov eax, dword ptr ds:[_streamCount]
inc edi
add esi, 030h
cmp edi, eax
jl short loc_406910
loc_406935:
lea edx, [eax*4 + 4]
push edx
push 040h
call dword ptr ds:[__imp__LocalAlloc@8]
push offset semaphoreName
mov dword ptr ds:[_requestQueue], eax
mov eax, dword ptr ds:[_streamCount]
push 5
push 0
inc eax
push 0
mov dword ptr ds:[_requestQueueHead], 0
mov dword ptr ds:[_requestQueueTail], 0
mov dword ptr ds:[_requestQueueSize], eax
call ebx
test eax, eax
mov dword ptr ds:[_streamSemaphore], eax
jne short loc_4069ab
push offset aCdvd_stream
push offset aSFailedToCreat
call near ptr _printf
add esp, 8
pop edi
pop esi
pop ebx
ret
loc_406995:
push offset aCdvd_stream
push offset aSFailedToCre_0
call near ptr _printf
add esp, 8
pop edi
pop esi
pop ebx
ret
loc_4069ab:
push offset _streamingThreadId
push 4
push 0
push offset _StreamReaderThread
push 010000h
push 0
call dword ptr ds:[__imp__CreateThread@24]
test eax, eax
mov dword ptr ds:[_streamingThread], eax
jne short loc_4069e5
push offset aCdvd_stream
push offset aSFailedToCre_1
call near ptr _printf
add esp, 8
pop edi
pop esi
pop ebx
ret
loc_4069e5:
call dword ptr ds:[__imp__GetCurrentThread@0]
push eax
call dword ptr ds:[__imp__GetThreadPriority@4]
mov ecx, dword ptr ds:[_streamingThread]
push eax
push ecx
call dword ptr ds:[__imp__SetThreadPriority@8]
mov edx, dword ptr ds:[_streamingThread]
push edx
call dword ptr ds:[__imp__ResumeThread@4]
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
