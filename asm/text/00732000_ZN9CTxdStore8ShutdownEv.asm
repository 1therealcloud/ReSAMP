.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZdlPv:near
public _ZN9CTxdStore8ShutdownEv
public loc_732032
public loc_73204c
public loc_732056
.text segment byte public use32 'CODE'
_ZN9CTxdStore8ShutdownEv:
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
test eax, eax
push esi
mov esi, eax
je short loc_732056
mov ecx, dword ptr [eax + 8]
test ecx, ecx
push edi
lea edi, [eax + 8]
jle short loc_73204c
mov cl, byte ptr [eax + 010h]
test cl, cl
je short loc_732032
mov eax, dword ptr [eax]
push eax
call near ptr _ZdlPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdlPv
add esp, 8
loc_732032:
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [edi], 0
mov dword ptr [esi + 0Ch], 0
loc_73204c:
push esi
call near ptr _ZdlPv
add esp, 4
pop edi
loc_732056:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
