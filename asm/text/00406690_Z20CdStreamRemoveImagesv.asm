.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamSynci:near
extern __imp__CloseHandle@4:byte
extern __imp__SetLastError@4:byte
extern _openStreamCount:byte
extern _streamCount:byte
extern _streamHandles:byte
extern _streamNames:byte
public _Z20CdStreamRemoveImagesv
public loc_4066a0
public loc_4066b3
public loc_4066d0
public loc_4066e5
public loc_4066fd
.text segment byte public use32 'CODE'
_Z20CdStreamRemoveImagesv:
mov eax, dword ptr ds:[_streamCount]
push ebx
push esi
xor ebx, ebx
xor esi, esi
cmp eax, ebx
jle short loc_4066b3
nop
loc_4066a0:
push esi
call near ptr _Z12CdStreamSynci
mov eax, dword ptr ds:[_streamCount]
add esp, 4
inc esi
cmp esi, eax
jl short loc_4066a0
loc_4066b3:
mov eax, dword ptr ds:[_openStreamCount]
xor esi, esi
cmp eax, ebx
jle short loc_4066fd
push ebp
mov ebp, dword ptr ds:[__imp__SetLastError@4]
push edi
mov edi, offset _streamNames
jmp short loc_4066d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4066d0:
push ebx
call ebp
mov eax, dword ptr [esi*4 + _streamHandles]
cmp eax, ebx
je short loc_4066e5
push eax
call dword ptr ds:[__imp__CloseHandle@4]
loc_4066e5:
mov eax, dword ptr ds:[_openStreamCount]
mov dword ptr [esi*4 + _streamHandles], ebx
mov byte ptr [edi], bl
inc esi
add edi, 040h
cmp esi, eax
jl short loc_4066d0
pop edi
pop ebp
loc_4066fd:
pop esi
mov dword ptr ds:[_openStreamCount], ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
