.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z8OpenFilePKcS0_:near
extern _Z8ReadLineiPci:near
extern _Z9CloseFilei:near
extern _ZN11FxManager_c14LoadFxSystemBPEPci:near
extern _ZN14FxMemoryPool_c8OptimiseEv:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern aFx:byte
extern aFx_system_data:byte
extern aR:byte
extern aS:byte
extern sscanf:near
public _ZN11FxManager_c13LoadFxProjectEPc
public loc_5c2440
public loc_5c2451
public loc_5c24cd
public loc_5c2555
public loc_5c25bf
.text segment byte public use32 'CODE'
_ZN11FxManager_c13LoadFxProjectEPc:
sub esp, 0200h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0210h]
lea edx, [esp + 0Ch]
mov ebp, ecx
mov eax, esi
sub edx, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c2440:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5c2440
lea eax, [esp + 0Ch]
lea edx, [eax + 1]
loc_5c2451:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5c2451
sub eax, edx
push offset aFx
mov byte ptr [esp + eax*1 + 0Ch], 050h
mov byte ptr [esp + eax*1 + 0Dh], 043h
mov byte ptr [esp + eax*1 + 0Eh], 02Eh
mov byte ptr [esp + eax*1 + 0Fh], 074h
mov byte ptr [esp + eax*1 + 010h], 078h
mov byte ptr [esp + eax*1 + 011h], 064h
mov byte ptr [esp + eax*1 + 012h], cl
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
lea ecx, [esp + 010h]
push ecx
push eax
mov dword ptr [ebp + 028h], eax
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
mov edx, dword ptr [ebp + 028h]
push edx
call near ptr _ZN9CTxdStore6AddRefEi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
mov eax, dword ptr [ebp + 028h]
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push offset aR
push esi
call near ptr _Z8OpenFilePKcS0_
mov ebx, eax
add esp, 01Ch
test ebx, ebx
jg short loc_5c24cd
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0200h
ret 4
loc_5c24cd:
push edi
push 0100h
lea ecx, [esp + 0114h]
push ecx
push ebx
call near ptr _Z8ReadLineiPci
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 0120h]
push offset aS
push eax
call near ptr sscanf
push 0100h
lea ecx, [esp + 012Ch]
push ecx
push ebx
call near ptr _Z8ReadLineiPci
push 0100h
lea edx, [esp + 0138h]
push edx
push ebx
call near ptr _Z8ReadLineiPci
lea eax, [esp + 0C0h]
push eax
lea ecx, [esp + 0144h]
push offset aS
push ecx
call near ptr sscanf
add esp, 03Ch
mov edi, offset aFx_system_data
lea esi, [esp + 090h]
mov ecx, 010h
xor edx, edx
repe cmpsb
jne short loc_5c25bf
loc_5c2555:
mov eax, dword ptr [esp + 0214h]
push ebx
push eax
mov ecx, ebp
call near ptr _ZN11FxManager_c14LoadFxSystemBPEPci
push 0100h
lea ecx, [esp + 0114h]
push ecx
push ebx
call near ptr _Z8ReadLineiPci
push 0100h
lea edx, [esp + 0120h]
push edx
push ebx
call near ptr _Z8ReadLineiPci
lea eax, [esp + 0A8h]
push eax
lea ecx, [esp + 012Ch]
push offset aS
push ecx
call near ptr sscanf
add esp, 024h
mov edi, offset aFx_system_data
lea esi, [esp + 090h]
mov ecx, 010h
xor edx, edx
repe cmpsb
je short loc_5c2555
loc_5c25bf:
push ebx
call near ptr _Z9CloseFilei
add esp, 4
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
lea ecx, [ebp + 0ACh]
call near ptr _ZN14FxMemoryPool_c8OptimiseEv
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0200h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
