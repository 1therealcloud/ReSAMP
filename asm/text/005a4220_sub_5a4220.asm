.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory8FindItemEjRjS0_:near
extern _ZN10CStreaming11RequestFileEiiiii:near
extern _ZN7CKeyGen17AppendStringToKeyEjPKc:near
extern _ZN8CClothes17ms_clothesImageIdE:byte
extern _getDefaultTxd:near
extern _playerImg:byte
extern a_txd:byte
extern n:byte
public sub_5a4220
public loc_5a4244
public loc_5a4260
.text segment byte public use32 'CODE'
sub_5a4220:
mov eax, dword ptr ds:[n]
sub esp, 8
push esi
push eax
call near ptr _getDefaultTxd
mov esi, eax
mov eax, dword ptr [esp + 014h]
add esp, 4
test eax, eax
jne short loc_5a4244
or eax, 0FFFFFFFFh
pop esi
add esp, 8
ret
loc_5a4244:
mov ecx, dword ptr ds:[n]
inc ecx
cmp ecx, 3
mov dword ptr ds:[n], ecx
jle short loc_5a4260
mov dword ptr ds:[n], 0
loc_5a4260:
push offset a_txd
push eax
call near ptr _ZN7CKeyGen17AppendStringToKeyEjPKc
add esp, 8
lea ecx, [esp + 4]
push ecx
lea edx, [esp + 0Ch]
push edx
push eax
mov ecx, offset _playerImg
call near ptr _ZN10CDirectory8FindItemEjRjS0_
mov eax, dword ptr ds:[_ZN8CClothes17ms_clothesImageIdE]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push 012h
push eax
push ecx
push edx
lea eax, [esi + 04E20h]
push eax
call near ptr _ZN10CStreaming11RequestFileEiiiii
add esp, 014h
mov eax, esi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
