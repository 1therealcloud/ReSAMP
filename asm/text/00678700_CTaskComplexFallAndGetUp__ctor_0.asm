.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexFallAndGetUp:byte
public CTaskComplexFallAndGetUp__ctor_0
public loc_678725
public loc_678739
public loc_67874d
public loc_678761
public loc_678768
public loc_678778
.text segment byte public use32 'CODE'
CTaskComplexFallAndGetUp__ctor_0:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [esp + 8]
cmp eax, 3
mov dword ptr [esi], offset __vt__CTaskComplexFallAndGetUp
db 077h,04Ah ; ja 0x678768
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x678778]
dd offset loc_678778
loc_678725:
mov dword ptr [esi + 0Ch], 018h
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 8
loc_678739:
mov dword ptr [esi + 0Ch], 01Ah
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 8
loc_67874d:
mov dword ptr [esi + 0Ch], 019h
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 8
loc_678761:
mov dword ptr [esi + 0Ch], 01Bh
loc_678768:
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_678778:
dd offset loc_678725
dd offset loc_67874d
dd offset loc_678739
dd offset loc_678761
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
