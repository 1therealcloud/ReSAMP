.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CLoadingScreen11m_aSplashesE:byte
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN9CSprite2d10SetTextureEPc:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern __ftol2:near
extern __imp__QueryPerformanceCounter@4:byte
extern _rand:near
extern _srand:near
extern aEax:byte
extern aLoadscD:byte
extern aLoadscs:byte
extern aLoadscs_txd:byte
extern aModelsTxd:byte
extern aNvidia:byte
extern aTitle_pc_us:byte
extern gta_empty_string:byte
extern sprintf:near
extern unk_858b14:byte
public _ZN14CLoadingScreen12LoadSplashesEhh
public loc_5900f0
public loc_590120
public loc_590128
public loc_590150
public loc_59016a
public loc_590180
public loc_5901a1
public loc_5901b5
public loc_5901cd
public loc_5901e5
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen12LoadSplashesEhh:
sub esp, 040h
push ebx
push ebp
push esi
push offset aModelsTxd
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset aLoadscs
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
mov esi, eax
push offset aLoadscs_txd
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 018h
xor eax, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5900f0:
mov byte ptr [esp + eax*1 + 018h], al
inc eax
cmp eax, 0Fh
jl short loc_5900f0
lea eax, [esp + 010h]
push eax
call dword ptr ds:[__imp__QueryPerformanceCounter@4]
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _srand
add esp, 4
xor ebp, ebp
mov ebx, 0Eh
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_590120:
test ebp, ebp
jne short loc_590128
xor eax, eax
jmp short loc_590150
loc_590128:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
lea edx, [ebx + 1]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
loc_590150:
cmp eax, ebx
mov cl, byte ptr [esp + eax*1 + 01Ch]
lea edi, [esp + eax*1 + 01Ch]
mov byte ptr [esp + ebp*1 + 02Ch], cl
jge short loc_59016a
mov ecx, ebx
lea esi, [esp + eax*1 + 01Dh]
sub ecx, eax
rep movsb
loc_59016a:
dec ebx
inc ebp
cmp ebp, 0Fh
jl short loc_590120
mov dl, byte ptr [esp + 01Ch]
mov bl, byte ptr [esp + 058h]
mov byte ptr [esp + 03Ah], dl
xor esi, esi
pop edi
loc_590180:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_5901b5
cmp bl, 1
jne short loc_5901a1
lea eax, [esp + 038h]
push offset aNvidia
push eax
call near ptr sprintf
add esp, 8
jmp short loc_5901e5
loc_5901a1:
lea ecx, [esp + 038h]
push offset aEax
push ecx
call near ptr sprintf
add esp, 8
jmp short loc_5901e5
loc_5901b5:
test esi, esi
jne short loc_5901cd
lea edx, [esp + 038h]
push offset aTitle_pc_us
push edx
call near ptr sprintf
add esp, 8
jmp short loc_5901e5
loc_5901cd:
movzx eax, byte ptr [esp + esi*1 + 028h]
push eax
lea ecx, [esp + 03Ch]
push offset aLoadscD
push ecx
call near ptr sprintf
add esp, 0Ch
loc_5901e5:
lea edx, [esp + 038h]
push edx
lea ecx, [esi*4 + _ZN14CLoadingScreen11m_aSplashesE]
call near ptr _ZN9CSprite2d10SetTextureEPc
inc esi
cmp esi, 7
jl short loc_590180
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
