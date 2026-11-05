.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CStuntJumpManager11m_iNumJumpsE:byte
extern _ZN17CStuntJumpManager17mp_poolStuntJumpsE:byte
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN5CPoolI10CStuntJumpS0_E3NewEv:near
public _ZN17CStuntJumpManager4LoadEv
public loc_5d5940
public loc_5d595f
.text segment byte public use32 'CODE'
_ZN17CStuntJumpManager4LoadEv:
push ecx
push esi
lea eax, [esp + 4]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 0Ch]
add esp, 8
xor esi, esi
test eax, eax
jle short loc_5d595f
jmp short loc_5d5940
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d5940:
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
call near ptr _ZN5CPoolI10CStuntJumpS0_E3NewEv
push 044h
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 0Ch]
add esp, 8
inc esi
cmp esi, eax
jl short loc_5d5940
loc_5d595f:
mov dword ptr ds:[_ZN17CStuntJumpManager11m_iNumJumpsE], eax
mov al, 1
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
