.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13LoadingScreenPKcS0_S0_:near
extern _Z24ConvertingTexturesScreenjjPKc:near
extern _ZN4CPad10UpdatePadsEv:near
extern _ZN4CPad6GetPadEi:near
extern unk_b73138:byte
extern unk_b733a8:byte
extern unk_c17050:byte
public _Z21DealWithTxdWriteErrorjjPKc
public loc_731538
public loc_731563
public loc_73156c
public loc_73156f
.text segment byte public use32 'CODE'
_Z21DealWithTxdWriteErrorjjPKc:
mov eax, dword ptr ds:[unk_c17050]
test eax, eax
jne short loc_73156f
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 014h]
loc_731538:
push esi
push edi
push ebx
call near ptr _Z24ConvertingTexturesScreenjjPKc
call near ptr _ZN4CPad10UpdatePadsEv
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 010h
cmp word ptr ds:[unk_b733a8], 0
je short loc_731563
cmp word ptr ds:[unk_b73138], 0
je short loc_73156c
loc_731563:
mov eax, dword ptr ds:[unk_c17050]
test eax, eax
je short loc_731538
loc_73156c:
pop edi
pop esi
pop ebx
loc_73156f:
push 0
push 0
push 0
mov dword ptr ds:[unk_c17050], 0
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 0Ch
mov dword ptr ds:[unk_c17050], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
