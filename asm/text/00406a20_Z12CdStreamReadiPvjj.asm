.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetLastError@0:byte
extern __imp__ReadFile@20:byte
extern __imp__ReleaseSemaphore@12:byte
extern __imp__SetFilePointer@16:byte
extern __imp__SetLastError@4:byte
extern _overlappedIO:byte
extern _printf:near
extern _requestQueue:byte
extern _requestQueueSize:byte
extern _requestQueueTail:byte
extern _streamHandles:byte
extern _streamSemaphore:byte
extern _streamingInitialized:byte
extern _streams:byte
extern aSignalSemaErro:byte
extern unk_8e4898:byte
public _Z12CdStreamReadiPvjj
public loc_406aec
public loc_406af6
public loc_406b37
public loc_406b3e
.text segment byte public use32 'CODE'
_Z12CdStreamReadiPvjj:
mov eax, dword ptr ds:[_streams]
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 018h]
lea ebp, [ebp + ebp*2]
mov edx, esi
push edi
shl ebp, 4
lea edi, [ebp + eax*1]
shr edx, 018h
mov eax, dword ptr [edx*4 + _streamHandles]
lea ecx, [ebx + esi*1]
push 0
mov dword ptr ds:[unk_8e4898], ecx
mov dword ptr [esp + 020h], eax
and esi, 0FFFFFFh
mov dword ptr [edi + 018h], eax
call dword ptr ds:[__imp__SetLastError@4]
mov eax, dword ptr ds:[_streamingInitialized]
test eax, eax
je near ptr loc_406af6
mov eax, dword ptr [edi + 4]
test eax, eax
jne near ptr loc_406b37
mov al, byte ptr [edi + 0Eh]
test al, al
jne near ptr loc_406b37
mov eax, dword ptr [esp + 018h]
mov dword ptr [edi + 010h], 0
mov dword ptr [edi], esi
mov dword ptr [edi + 4], ebx
mov dword ptr [edi + 8], eax
mov eax, dword ptr [esp + 014h]
mov byte ptr [edi + 0Dh], 0
mov ecx, dword ptr ds:[_requestQueueTail]
mov edx, dword ptr ds:[_requestQueue]
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr ds:[_requestQueueTail]
inc eax
cdq
idiv dword ptr ds:[_requestQueueSize]
mov ecx, dword ptr ds:[_streamSemaphore]
push 0
push 1
push ecx
mov dword ptr ds:[_requestQueueTail], edx
call dword ptr ds:[__imp__ReleaseSemaphore@12]
test eax, eax
jne short loc_406aec
push offset aSignalSemaErro
call near ptr _printf
add esp, 4
loc_406aec:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
loc_406af6:
mov eax, dword ptr ds:[_overlappedIO]
shl esi, 0Bh
test eax, eax
je short loc_406b3e
mov eax, dword ptr ds:[_streams]
mov ecx, dword ptr [esp + 01Ch]
lea edx, [ebp + eax*1 + 01Ch]
push edx
push 0
mov dword ptr [ebp + eax*1 + 024h], esi
mov eax, dword ptr [esp + 020h]
shl ebx, 0Bh
push ebx
push eax
push ecx
call dword ptr ds:[__imp__ReadFile@20]
test eax, eax
jne short loc_406aec
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 03E5h
je short loc_406aec
loc_406b37:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_406b3e:
push 0
push 0
push esi
mov esi, dword ptr [esp + 028h]
push esi
call dword ptr ds:[__imp__SetFilePointer@16]
mov eax, dword ptr [esp + 018h]
push 0
lea edx, [esp + 018h]
push edx
shl ebx, 0Bh
push ebx
push eax
push esi
call dword ptr ds:[__imp__ReadFile@20]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
