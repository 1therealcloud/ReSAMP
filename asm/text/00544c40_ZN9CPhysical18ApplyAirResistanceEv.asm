.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones29DoExtraAirResistanceForPlayerEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __CIpow:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_862cd0:byte
extern unk_8d34a8:byte
public _ZN9CPhysical18ApplyAirResistanceEv
public loc_544ca2
public loc_544cf0
public loc_544cfe
.text segment byte public use32 'CODE'
_ZN9CPhysical18ApplyAirResistanceEv:
push ecx
push esi
mov esi, ecx
fld dword ptr [esi + 098h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_544ca2
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
je short loc_544ca2
fld dword ptr [esi + 098h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fld st(0)
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
fld st(0)
fmul dword ptr [esi + 050h]
fstp dword ptr [esi + 050h]
fld st(0)
fmul dword ptr [esi + 054h]
fstp dword ptr [esi + 054h]
fmul dword ptr [esi + 058h]
fstp dword ptr [esi + 058h]
pop esi
pop ecx
ret
loc_544ca2:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr [esi + 098h]
fstp dword ptr [esp + 4]
call near ptr _ZN10CCullZones29DoExtraAirResistanceForPlayerEv
test al, al
je short loc_544cfe
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_544cfe
mov eax, dword ptr [esi + 0594h]
test eax, eax
je short loc_544cf0
cmp eax, 9
jne short loc_544cfe
loc_544cf0:
fld dword ptr ds:[unk_8d34a8]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 4]
loc_544cfe:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 4]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
fld dword ptr [esi + 050h]
fmul dword ptr ds:[unk_862cd0]
fstp dword ptr [esi + 050h]
fld dword ptr [esi + 054h]
fmul dword ptr ds:[unk_862cd0]
fstp dword ptr [esi + 054h]
fld dword ptr [esi + 058h]
fmul dword ptr ds:[unk_862cd0]
fstp dword ptr [esi + 058h]
pop esi
pop ecx
ret
.text ends
end
