.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CMenuManager17SwapTexturesRoundEh:near
extern _ZN9CSprite2d6DeleteEv:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore9RemoveTxdEi:near
extern aFrontend1:byte
extern aFrontend2:byte
extern aFrontend_pc:byte
public _ZN12CMenuManager14UnloadTexturesEv
public loc_574665
public loc_574692
public loc_5746c0
public loc_5746e0
.text segment byte public use32 'CODE'
_ZN12CMenuManager14UnloadTexturesEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 015Ch]
test al, al
je near ptr loc_5746e0
push ebx
push ebp
push edi
push 0
call near ptr _ZN12CMenuManager17SwapTexturesRoundEh
push offset aFrontend1
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
mov ebp, eax
lea edi, [esi + 0F8h]
mov ebx, 0Dh
loc_574665:
mov ecx, edi
call near ptr _ZN9CSprite2d6DeleteEv
add edi, 4
dec ebx
jne short loc_574665
push ebp
call near ptr _ZN9CTxdStore9RemoveTxdEi
push offset aFrontend_pc
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 8
mov ebp, eax
lea edi, [esi + 0154h]
mov ebx, 2
loc_574692:
mov ecx, edi
call near ptr _ZN9CSprite2d6DeleteEv
add edi, 4
dec ebx
jne short loc_574692
push ebp
call near ptr _ZN9CTxdStore9RemoveTxdEi
push offset aFrontend2
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 8
mov ebp, eax
lea edi, [esi + 012Ch]
mov ebx, 8
nop
loc_5746c0:
mov ecx, edi
call near ptr _ZN9CSprite2d6DeleteEv
add edi, 4
dec ebx
jne short loc_5746c0
push ebp
call near ptr _ZN9CTxdStore9RemoveTxdEi
add esp, 4
pop edi
pop ebp
mov byte ptr [esi + 015Ch], 0
pop ebx
loc_5746e0:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
