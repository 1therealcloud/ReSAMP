.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern aSS_1:byte
extern sscanf:near
public _ZN11CFileLoader13LoadTXDParentEPKc
public loc_5b7620
public loc_5b763f
public loc_5b7659
.text segment byte public use32 'CODE'
_ZN11CFileLoader13LoadTXDParentEPKc:
mov edx, dword ptr [esp + 4]
sub esp, 040h
push esi
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 8]
push ecx
push offset aSS_1
push edx
call near ptr sscanf
lea eax, [esp + 014h]
push eax
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 014h
cmp esi, -1
jne short loc_5b7620
lea ecx, [esp + 4]
push ecx
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_5b7620:
lea edx, [esp + 024h]
push edx
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
cmp eax, -1
jne short loc_5b763f
lea eax, [esp + 024h]
push eax
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
loc_5b763f:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [esi + edx*1], 0
jns short loc_5b7659
xor ecx, ecx
mov word ptr [ecx + 6], ax
pop esi
add esp, 040h
ret
loc_5b7659:
mov ecx, dword ptr [ecx]
lea edx, [esi + esi*2]
lea ecx, [ecx + edx*4]
mov word ptr [ecx + 6], ax
pop esi
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
