.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN6CRadar10InitialiseEv:near
extern unk_ba8710:byte
public _ZN6CRadar4LoadEv
public loc_5d53d2
public loc_5d53fc
public loc_5d5403
public loc_5d5405
.text segment byte public use32 'CODE'
_ZN6CRadar4LoadEv:
push ebx
push esi
push edi
call near ptr _ZN6CRadar10InitialiseEv
mov esi, offset unk_ba8710
mov edi, 0AFh
loc_5d53d2:
lea eax, [esi - 020h]
push 028h
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_5d5405
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1 - 1]
dec eax
test bl, bl
jns short loc_5d53fc
xor eax, eax
jmp short loc_5d5403
loc_5d53fc:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
loc_5d5403:
mov dword ptr [esi], eax
loc_5d5405:
add esi, 028h
dec edi
jne short loc_5d53d2
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
