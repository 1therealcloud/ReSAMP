.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetOverlappedResult@16:byte
extern __imp__WaitForSingleObject@8:byte
extern _overlappedIO:byte
extern _streamingInitialized:byte
extern _streams:byte
public _Z12CdStreamSynci
public loc_406494
public loc_40649d
public loc_4064d1
.text segment byte public use32 'CODE'
_Z12CdStreamSynci:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_streams]
lea eax, [eax + eax*2]
shl eax, 4
push esi
lea esi, [ecx + eax*1]
mov eax, dword ptr ds:[_streamingInitialized]
test eax, eax
je short loc_40649d
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_406494
mov byte ptr [esi + 0Dh], 1
mov edx, dword ptr [esi + 014h]
push -1
push edx
call dword ptr ds:[__imp__WaitForSingleObject@8]
loc_406494:
mov byte ptr [esi + 0Eh], 0
mov eax, dword ptr [esi + 010h]
pop esi
ret
loc_40649d:
mov eax, dword ptr ds:[_overlappedIO]
test eax, eax
je short loc_4064d1
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_4064d1
mov edx, dword ptr [esi + 018h]
db 068h,01h,00h,00h,00h ; push 1
lea eax, [esp + 0Ch]
push eax
lea ecx, [esi + 01Ch]
push ecx
push edx
call dword ptr ds:[__imp__GetOverlappedResult@16]
dec eax
neg eax
sbb eax, eax
and eax, 0FEh
pop esi
ret
loc_4064d1:
db 031h,0C0h ; xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
