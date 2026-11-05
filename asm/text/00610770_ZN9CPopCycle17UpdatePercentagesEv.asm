.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern _ZN9CPopCycle24GetCurrentPercOther_PedsEv:near
extern currentPopcycleGroup:byte
extern fOne:byte
extern g_blendDistInv_:byte
extern gfLaRiotsLightMult:byte
extern unk_858b10:byte
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c58:byte
extern unk_858cc8:byte
extern unk_858f34:byte
extern unk_858fcc:byte
extern unk_c0bc30:byte
extern unk_c0bc34:byte
extern unk_c0bc38:byte
extern unk_c0bc3c:byte
extern unk_c0bc40:byte
extern unk_c0bc44:byte
extern unk_c0bc48:byte
extern unk_c0bc4c:byte
extern unk_c0bc50:byte
extern unk_c0bc54:byte
extern unk_c0bc58:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0de38:byte
extern unk_c0e018:byte
extern unk_c0e1f8:byte
extern unk_c0e3d8:byte
extern unk_c0e5b8:byte
extern unk_c0e798:byte
extern unk_c0e978:byte
public _ZN9CPopCycle17UpdatePercentagesEv
public loc_6107a8
public loc_6107ae
public loc_610810
public loc_610839
public loc_61086b
public loc_610879
public loc_61087f
public loc_61089d
public loc_6108be
public loc_6108cc
public loc_6108ed
public loc_6108fb
public loc_610905
public loc_61095e
public loc_61097e
public loc_610a6d
public loc_610ac3
public loc_610aec
public loc_610bc4
public loc_610bc8
public loc_610bd8
.text segment byte public use32 'CODE'
_ZN9CPopCycle17UpdatePercentagesEv:
sub esp, 01Ch
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx eax, byte ptr [ecx + 0Ah]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c58]
fld dword ptr ds:[unk_858b1c]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6107a8
fstp st(0)
mov dword ptr ds:[unk_c0bc58], 03DCCCCCDh
jmp short loc_6107ae
loc_6107a8:
fstp dword ptr ds:[unk_c0bc58]
loc_6107ae:
movzx eax, byte ptr [ecx + 8]
movzx edx, byte ptr [ecx + 9]
add edx, eax
movzx eax, byte ptr [ecx + 7]
add edx, eax
movzx eax, byte ptr [ecx + 6]
add edx, eax
movzx eax, byte ptr [ecx + 5]
add edx, eax
movzx eax, byte ptr [ecx + 4]
add edx, eax
movzx eax, byte ptr [ecx + 3]
add edx, eax
movzx eax, byte ptr [ecx + 2]
add edx, eax
movzx eax, byte ptr [ecx + 1]
add edx, eax
movzx eax, byte ptr [ecx]
add edx, eax
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c58]
fld dword ptr ds:[unk_858b8c]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_610839
fstp st(0)
mov dword ptr ds:[unk_c0bc54], 03F000000h
loc_610810:
fld dword ptr ds:[unk_858c24]
fsub dword ptr ds:[unk_c0bc54]
fld dword ptr ds:[unk_858b10]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_610879
fstp st(0)
mov dword ptr ds:[unk_c0bc50], 03CF5C28Fh
jmp short loc_61087f
loc_610839:
fst dword ptr ds:[unk_c0bc54]
fcomp dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 5
jp short loc_610810
fld dword ptr ds:[unk_858b38]
fcomp dword ptr ds:[unk_c0bc54]
fnstsw ax
test ah, 041h
jne short loc_61086b
mov dword ptr ds:[unk_c0bc50], 03CA3D70Ah
jmp short loc_61087f
loc_61086b:
mov edx, dword ptr ds:[unk_c0bc54]
mov dword ptr ds:[unk_c0bc50], edx
jmp short loc_61087f
loc_610879:
fstp dword ptr ds:[unk_c0bc50]
loc_61087f:
xor eax, eax
mov al, byte ptr [ecx + 0Fh]
and eax, 01Fh
add eax, -4
cmp eax, 0Dh
db 077h,076h ; ja 0x610905
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x610bd8]
dd offset loc_610bd8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x610bc8]
dd offset loc_610bc8
loc_61089d:
fld dword ptr ds:[unk_c0bc50]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6108be
fld dword ptr ds:[unk_c0bc50]
fstp dword ptr ds:[unk_c0bc50]
jmp short loc_610905
loc_6108be:
fld dword ptr ds:[unk_858b1c]
fstp dword ptr ds:[unk_c0bc50]
jmp short loc_610905
loc_6108cc:
fld dword ptr ds:[unk_c0bc50]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne short loc_6108ed
fld dword ptr ds:[unk_c0bc50]
fstp dword ptr ds:[unk_c0bc50]
jmp short loc_610905
loc_6108ed:
fld dword ptr ds:[g_blendDistInv_]
fstp dword ptr ds:[unk_c0bc50]
jmp short loc_610905
loc_6108fb:
mov dword ptr ds:[unk_c0bc50], 0
loc_610905:
fld dword ptr ds:[unk_c0bc50]
fadd dword ptr ds:[unk_c0bc54]
fadd dword ptr ds:[unk_c0bc58]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_61095e
fdivr dword ptr ds:[fOne]
mov dword ptr ds:[unk_c0bc4c], 0
fld dword ptr ds:[unk_c0bc58]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c0bc58]
fld dword ptr ds:[unk_c0bc54]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c0bc54]
fmul dword ptr ds:[unk_c0bc50]
fstp dword ptr ds:[unk_c0bc50]
jmp short loc_61097e
loc_61095e:
fstp st(0)
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_c0bc58]
fsub dword ptr ds:[unk_c0bc54]
fsub dword ptr ds:[unk_c0bc50]
fstp dword ptr ds:[unk_c0bc4c]
loc_61097e:
mov ecx, dword ptr ds:[unk_c0bc74]
mov edx, dword ptr ds:[unk_c0bc70]
lea eax, [edx + ecx*2]
mov ecx, dword ptr ds:[currentPopcycleGroup]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
movzx edx, byte ptr [eax + unk_c0e3d8]
movzx ecx, byte ptr [eax + unk_c0e1f8]
mov dword ptr [esp + 0Ch], edx
movzx edx, byte ptr [eax + unk_c0e018]
fild dword ptr [esp + 0Ch]
movzx eax, byte ptr [eax + unk_c0de38]
fmul dword ptr ds:[unk_c0bc58]
mov dword ptr [esp + 0Ch], ecx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmul dword ptr ds:[unk_858c58]
push esi
fstp dword ptr [esp + 8]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_c0bc54]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_c0bc50]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_c0bc4c]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN9CPopCycle24GetCurrentPercOther_PedsEv
mov ecx, dword ptr ds:[unk_c0bc74]
mov edx, dword ptr ds:[unk_c0bc70]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
lea eax, [edx + ecx*2]
mov ecx, dword ptr ds:[currentPopcycleGroup]
lea eax, [eax + eax*4]
fmul dword ptr ds:[unk_c0bc4c]
movzx esi, byte ptr [ecx + eax*4 + unk_c0e798]
mov dword ptr [esp + 4], esi
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 018h]
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_610a6d
cmp esi, 014h
jg short loc_610a6d
mov dword ptr [esp + 4], 014h
loc_610a6d:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
fstp dword ptr [esp + 014h]
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
pop esi
je short loc_610ac3
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_610ac3
fld dword ptr ds:[gfLaRiotsLightMult]
fsub dword ptr ds:[unk_858c58]
fst dword ptr ds:[gfLaRiotsLightMult]
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 5
jp short loc_610aec
mov dword ptr ds:[gfLaRiotsLightMult], 03F19999Ah
jmp short loc_610aec
loc_610ac3:
fld dword ptr ds:[gfLaRiotsLightMult]
fadd dword ptr ds:[unk_858c58]
fst dword ptr ds:[gfLaRiotsLightMult]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_610aec
mov dword ptr ds:[gfLaRiotsLightMult], 03F800000h
loc_610aec:
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov edx, dword ptr ds:[unk_c0bc74]
fld dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c0bc70]
lea eax, [eax + edx*2]
fmul st(0), st(1)
mov edx, dword ptr ds:[currentPopcycleGroup]
lea ecx, [eax + eax*4]
movzx eax, byte ptr [edx + ecx*4 + unk_c0e5b8]
fstp dword ptr ds:[unk_c0e978]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c0bc48]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c0bc44]
fmul dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fstp dword ptr ds:[unk_c0bc40]
fild dword ptr [esp + 014h]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c0bc3c]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c0bc38]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr ds:[unk_c0bc34]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_c0bc30]
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_610bc4
fld dword ptr ds:[unk_c0bc3c]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr ds:[unk_c0bc3c]
fld dword ptr ds:[unk_c0bc38]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr ds:[unk_c0bc38]
fld dword ptr ds:[unk_c0bc34]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr ds:[unk_c0bc34]
fld dword ptr ds:[unk_c0bc30]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr ds:[unk_c0bc30]
loc_610bc4:
add esp, 01Ch
ret
loc_610bc8:
dd offset loc_61089d
dd offset loc_6108cc
dd offset loc_6108fb
dd offset loc_610905
loc_610bd8:
db 00h,01h,03h,03h,02h,03h,03h,03h,03h,03h,00h,03h,00h,02h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
