.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN11CPopulation23m_bDontCreateRandomCopsE:byte
extern _ZN11CPopulation30m_bDontCreateRandomGangMembersE:byte
extern _ZN11CTheScripts19ForceRandomCarModelE:byte
extern _ZN15CLoadedCarGroup13PickRandomCarEbb:near
extern _ZN8CCarCtrl20ChoosePoliceCarModelEj:near
extern _ZN9CGangWars22GangWarFightingGoingOnEv:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern __ftol2:near
extern _rand:near
extern random:near
extern sub_614490:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858c7c:byte
extern unk_858f84:byte
extern unk_8e4cd0:byte
extern unk_96915b:byte
extern unk_96917a:byte
extern unk_c0bc30:byte
extern unk_c0bc34:byte
extern unk_c0bc38:byte
extern unk_c0bc3c:byte
extern unk_c0f074:byte
extern unk_c0f240:byte
public _ZN8CCarCtrl11ChooseModelEPi
public loc_424d3c
public loc_424d9c
public loc_424da3
public loc_424e25
public loc_424e52
public loc_424e67
public loc_424ee5
public loc_424ef1
public loc_424f08
public loc_424f28
public loc_424f76
public loc_424f79
public loc_424f7c
.text segment byte public use32 'CODE'
_ZN8CCarCtrl11ChooseModelEPi:
sub esp, 8
fld dword ptr ds:[unk_c0bc30]
fadd dword ptr ds:[unk_c0bc34]
fadd dword ptr ds:[unk_c0bc38]
fadd dword ptr ds:[unk_c0bc3c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jle near ptr loc_424d9c
mov al, byte ptr ds:[unk_96917a]
test al, al
je short loc_424d3c
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
test eax, eax
jne short loc_424d9c
loc_424d3c:
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov cl, byte ptr ds:[unk_96915b]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 4]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr ds:[unk_c0bc3c]
db 0D8h,074h,024h,00h ; fdiv dword ptr [esp]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_424da3
test cl, cl
jne short loc_424da3
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [eax], 019h
movzx eax, word ptr ds:[unk_c0f240]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
je near ptr loc_424f7c
loc_424d9c:
or eax, 0FFFFFFFFh
add esp, 8
ret
loc_424da3:
fld dword ptr ds:[unk_c0bc38]
push ebp
fadd dword ptr ds:[unk_c0bc3c]
push esi
push edi
fdiv dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_424e52
test cl, cl
jne near ptr loc_424e52
fld dword ptr ds:[unk_c0bc34]
fadd dword ptr ds:[unk_c0bc38]
fadd dword ptr ds:[unk_c0bc3c]
fdiv dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_424e25
call near ptr _ZN9CGangWars22GangWarFightingGoingOnEv
test al, al
jne near ptr loc_424f76
mov al, byte ptr ds:[_ZN11CPopulation23m_bDontCreateRandomCopsE]
test al, al
jne near ptr loc_424f76
mov edx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr [edx], 0Dh
pop ebp
add esp, 8
mov dword ptr [esp + 4], 0
jmp near ptr _ZN8CCarCtrl20ChoosePoliceCarModelEj
loc_424e25:
mov eax, dword ptr [esp + 018h]
mov dword ptr [eax], 0
mov eax, dword ptr ds:[_ZN11CTheScripts19ForceRandomCarModelE]
cmp eax, -1
jne near ptr loc_424f79
push 0
push 1
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup13PickRandomCarEbb
pop edi
pop esi
pop ebp
add esp, 8
ret
loc_424e52:
mov al, byte ptr ds:[_ZN11CPopulation30m_bDontCreateRandomGangMembersE]
test al, al
je short loc_424e67
pop edi
pop esi
mov eax, 0FFFFFFFFh
pop ebp
add esp, 8
ret
loc_424e67:
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx edx, byte ptr [ecx + 8]
movzx eax, byte ptr [ecx + 9]
add eax, edx
movzx edx, byte ptr [ecx + 7]
add eax, edx
movzx edx, byte ptr [ecx + 6]
add eax, edx
movzx edx, byte ptr [ecx + 5]
add eax, edx
movzx edx, byte ptr [ecx + 4]
add eax, edx
movzx edx, byte ptr [ecx + 3]
add eax, edx
movzx edx, byte ptr [ecx + 2]
add eax, edx
movzx edx, byte ptr [ecx + 1]
movzx ecx, byte ptr [ecx]
add eax, edx
add eax, ecx
xor esi, esi
test eax, eax
mov dword ptr [esp + 0Ch], eax
jle near ptr loc_424f76
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 0Ch]
call near ptr __ftol2
mov edx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx ecx, byte ptr [edx]
cmp ecx, eax
jge short loc_424ef1
movzx ecx, byte ptr [edx]
loc_424ee5:
sub eax, ecx
movzx ecx, byte ptr [edx + esi*1 + 1]
inc esi
cmp ecx, eax
jl short loc_424ee5
loc_424ef1:
mov al, byte ptr ds:[unk_96915b]
test al, al
je short loc_424f08
push 9
push 0
call near ptr random
add esp, 8
mov esi, eax
loc_424f08:
mov eax, dword ptr [esp + 018h]
lea edx, [esi + 0Eh]
push esi
mov dword ptr [eax], edx
call near ptr sub_614490
add esp, 4
test eax, eax
jl short loc_424f76
xor ebp, ebp
imul esi, esi, 017h
mov edi, 07D0h
loc_424f28:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858f84]
call near ptr __ftol2
lea ecx, [esi + eax*1]
cmp word ptr [ecx*2 + unk_c0f074], di
je short loc_424f28
lea edx, [esi + eax*1]
movzx eax, word ptr [edx*2 + unk_c0f074]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
je short loc_424f79
inc ebp
cmp ebp, 0Ah
jl short loc_424f28
loc_424f76:
or eax, 0FFFFFFFFh
loc_424f79:
pop edi
pop esi
pop ebp
loc_424f7c:
add esp, 8
ret
.text ends
end
