.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamOpenPKcb:near
extern _Z12CdStreamReadiPvjj:near
extern _Z18CdStreamInitThreadv:near
extern _Z20CdStreamRemoveImagesv:near
extern _ZN10CMemoryMgr11MallocAlignEjj:near
extern _ZN10CMemoryMgr9FreeAlignEPv:near
extern __imp__GetDiskFreeSpaceA@20:byte
extern __imp__LocalAlloc@8:byte
extern __imp__SetLastError@4:byte
extern _openStreamCount:byte
extern _overlappedIO:byte
extern _streamCount:byte
extern _streamCreateFlags:byte
extern _streamHandles:byte
extern _streamNames:byte
extern _streamingInitialized:byte
extern _streams:byte
extern aModelsGta3_img:byte
extern unk_8e4898:byte
public _Z12CdStreamIniti
public loc_406b90
public loc_406bcd
public loc_406c78
.text segment byte public use32 'CODE'
_Z12CdStreamIniti:
sub esp, 010h
push edi
mov ecx, 020h
xor eax, eax
mov edi, offset _streamHandles
mov edx, offset _streamNames
rep stosd
jmp short loc_406b90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_406b90:
mov byte ptr [edx], 0
add edx, 040h
cmp edx, offset unk_8e4898
jl short loc_406b90
lea eax, [esp + 8]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 0Ch]
push edx
lea eax, [esp + 01Ch]
push eax
push 0
call dword ptr ds:[__imp__GetDiskFreeSpaceA@20]
mov ecx, dword ptr [esp + 4]
xor eax, eax
cmp ecx, 0800h
ja short loc_406bcd
mov eax, 020000000h
loc_406bcd:
push esi
push 0
push ecx
or eax, 040000000h
push 0800h
mov dword ptr ds:[_overlappedIO], 1
mov dword ptr ds:[_streamCreateFlags], eax
mov dword ptr ds:[_streamingInitialized], 0
call near ptr _ZN10CMemoryMgr11MallocAlignEjj
add esp, 0Ch
push 0
mov edi, eax
call dword ptr ds:[__imp__SetLastError@4]
mov eax, dword ptr [esp + 01Ch]
lea ecx, [eax + eax*2]
shl ecx, 4
push ecx
push 040h
mov dword ptr ds:[_openStreamCount], 0
mov dword ptr ds:[_streamCount], eax
call dword ptr ds:[__imp__LocalAlloc@8]
push 0
push offset aModelsGta3_img
mov dword ptr ds:[_streams], eax
call near ptr _Z12CdStreamOpenPKcb
push 1
push 0
push edi
push 0
call near ptr _Z12CdStreamReadiPvjj
add esp, 018h
mov esi, eax
call near ptr _Z20CdStreamRemoveImagesv
cmp esi, 1
pop esi
mov dword ptr ds:[_streamingInitialized], 1
je short loc_406c78
mov eax, dword ptr ds:[_streamCreateFlags]
and eax, 0BFFFFFFFh
mov dword ptr ds:[_overlappedIO], 0
mov dword ptr ds:[_streamCreateFlags], eax
loc_406c78:
call near ptr _Z18CdStreamInitThreadv
push edi
call near ptr _ZN10CMemoryMgr9FreeAlignEPv
add esp, 4
pop edi
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
