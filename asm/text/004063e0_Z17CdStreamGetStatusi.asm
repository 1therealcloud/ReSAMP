.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WaitForSingleObjectEx@12:byte
extern _overlappedIO:byte
extern _streamingInitialized:byte
extern _streams:byte
public _Z17CdStreamGetStatusi
public loc_406408
public loc_406415
public loc_406427
public loc_40644b
.text segment byte public use32 'CODE'
_Z17CdStreamGetStatusi:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[_streams]
lea ecx, [eax + eax*2]
mov eax, dword ptr ds:[_streamingInitialized]
shl ecx, 4
add ecx, edx
test eax, eax
je short loc_406427
mov al, byte ptr [ecx + 0Eh]
test al, al
je short loc_406408
mov eax, 0FFh
ret
loc_406408:
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_406415
mov eax, 0FAh
ret
loc_406415:
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_40644b
mov eax, dword ptr [ecx + 010h]
mov dword ptr [ecx + 010h], 0
ret
loc_406427:
mov eax, dword ptr ds:[_overlappedIO]
test eax, eax
je short loc_40644b
mov eax, dword ptr [ecx + 018h]
db 068h,01h,00h,00h,00h ; push 1
push 0
push eax
call dword ptr ds:[__imp__WaitForSingleObjectEx@12]
neg eax
sbb eax, eax
and eax, 0FFh
ret
loc_40644b:
xor eax, eax
ret
db 090h,090h
.text ends
end
