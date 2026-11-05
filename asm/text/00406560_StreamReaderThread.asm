.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetLastError@0:byte
extern __imp__GetOverlappedResult@16:byte
extern __imp__ReadFile@20:byte
extern __imp__ReleaseSemaphore@12:byte
extern __imp__SetFilePointer@16:byte
extern __imp__WaitForSingleObject@8:byte
extern _overlappedIO:byte
extern _requestQueue:byte
extern _requestQueueHead:byte
extern _requestQueueSize:byte
extern _requestQueueTail:byte
extern _streamSemaphore:byte
extern _streams:byte
public _StreamReaderThread
public loc_406570
public loc_406590
public loc_406599
public loc_4065e5
public loc_406610
public loc_406619
public loc_40664b
public loc_40664e
public loc_406669
public loc_40667e
.text segment byte public use32 'CODE'
_StreamReaderThread:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr ds:[__imp__ReadFile@20]
push esi
push edi
xor ebx, ebx
nop
loc_406570:
mov eax, dword ptr ds:[_streamSemaphore]
push -1
push eax
call dword ptr ds:[__imp__WaitForSingleObject@8]
mov eax, dword ptr ds:[_requestQueueHead]
cmp eax, dword ptr ds:[_requestQueueTail]
jne short loc_406590
or eax, 0FFFFFFFFh
jmp short loc_406599
loc_406590:
mov ecx, dword ptr ds:[_requestQueue]
mov eax, dword ptr [ecx + eax*4]
loc_406599:
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_streams]
shl edx, 4
lea esi, [edx + eax*1]
mov byte ptr [esi + 0Eh], 1
cmp dword ptr [esi + 010h], ebx
jne near ptr loc_40664e
mov ecx, dword ptr [esi]
mov eax, dword ptr ds:[_overlappedIO]
shl ecx, 0Bh
cmp eax, ebx
je short loc_406619
mov dword ptr [esi + 024h], ecx
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 018h]
lea edi, [esi + 01Ch]
push edi
push ebx
shl edx, 0Bh
push edx
push eax
push ecx
call ebp
cmp eax, 1
jne short loc_4065e5
mov dword ptr [esi + 010h], ebx
jmp short loc_40664e
loc_4065e5:
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 03E5h
jne short loc_406610
mov eax, dword ptr [esi + 018h]
push 1
lea edx, [esp + 014h]
push edx
push edi
push eax
call dword ptr ds:[__imp__GetOverlappedResult@16]
dec eax
neg eax
sbb eax, eax
and eax, 0FEh
jmp short loc_40664b
loc_406610:
mov dword ptr [esi + 010h], 0FEh
jmp short loc_40664e
loc_406619:
mov edx, dword ptr [esi + 018h]
push ebx
push ebx
push ecx
push edx
call dword ptr ds:[__imp__SetFilePointer@16]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
push ebx
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esi + 018h]
shl ecx, 0Bh
push ecx
push edx
push eax
call ebp
neg eax
sbb eax, eax
and eax, 0FFFFFF02h
add eax, 0FEh
loc_40664b:
mov dword ptr [esi + 010h], eax
loc_40664e:
mov eax, dword ptr ds:[_requestQueueHead]
cmp eax, dword ptr ds:[_requestQueueTail]
je short loc_406669
inc eax
cdq
idiv dword ptr ds:[_requestQueueSize]
mov dword ptr ds:[_requestQueueHead], edx
loc_406669:
mov dword ptr [esi + 4], ebx
cmp byte ptr [esi + 0Dh], bl
je short loc_40667e
mov ecx, dword ptr [esi + 014h]
push ebx
push 1
push ecx
call dword ptr ds:[__imp__ReleaseSemaphore@12]
loc_40667e:
mov byte ptr [esi + 0Eh], bl
jmp near ptr loc_406570
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
