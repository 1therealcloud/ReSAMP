.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern StationDist:byte
extern fOne:byte
extern fRailTrackOneLength:byte
extern fZero:byte
extern unk_858a10:byte
extern unk_858b40:byte
extern unk_858b58:byte
extern unk_858b8c:byte
extern unk_858c80:byte
extern unk_858f40:byte
extern unk_858f44:byte
extern unk_c3804c:byte
public sub_6f5ba0
public loc_6f5bf0
public loc_6f5c04
public loc_6f5c0a
public loc_6f5c13
public loc_6f5c22
public loc_6f5c30
public loc_6f5c3f
public loc_6f5c50
public loc_6f5c52
public loc_6f5c93
public loc_6f5c9a
public loc_6f5cab
public loc_6f5cb1
public loc_6f5cc9
.text segment byte public use32 'CODE'
sub_6f5ba0:
push ecx
push edi
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [edi], 042480000h
mov al, byte ptr [ecx + 05C0h]
test al, al
mov dword ptr [esp + 4], 0461C4000h
jne near ptr loc_6f5cc9
fld dword ptr ds:[fRailTrackOneLength]
mov dl, byte ptr [ecx + 05B8h]
fmul dword ptr ds:[unk_858b8c]
shr dl, 6
fld dword ptr ds:[fRailTrackOneLength]
push esi
fmul dword ptr ds:[unk_858f40]
and dl, 1
mov esi, offset StationDist
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f5bf0:
test dl, dl
fld dword ptr [esi]
fsub dword ptr [ecx + 05A8h]
je short loc_6f5c04
fadd dword ptr ds:[unk_858a10]
jmp short loc_6f5c0a
loc_6f5c04:
fsub dword ptr ds:[unk_858a10]
loc_6f5c0a:
fcom st(2)
fnstsw ax
test ah, 041h
jne short loc_6f5c22
loc_6f5c13:
fsub dword ptr ds:[fRailTrackOneLength]
fcom st(2)
fnstsw ax
test ah, 041h
je short loc_6f5c13
loc_6f5c22:
fcom st(1)
fnstsw ax
test ah, 5
jp short loc_6f5c3f
jmp short loc_6f5c30
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6f5c30:
fadd dword ptr ds:[fRailTrackOneLength]
fcom st(1)
fnstsw ax
test ah, 5
jnp short loc_6f5c30
loc_6f5c3f:
test dl, dl
fcom dword ptr ds:[fZero]
fnstsw ax
je short loc_6f5c93
test ah, 041h
je short loc_6f5c9a
loc_6f5c50:
fstp st(0)
loc_6f5c52:
add esi, 4
cmp esi, offset unk_c3804c
jl short loc_6f5bf0
fstp st(0)
pop esi
fstp st(0)
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858b58]
fnstsw ax
test ah, 5
jp short loc_6f5cab
fld dword ptr ds:[unk_858b58]
fsub dword ptr [esp + 4]
fmul dword ptr ds:[unk_858f44]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [edi]
jmp short loc_6f5cb1
loc_6f5c93:
test ah, 5
jp short loc_6f5c50
fchs
loc_6f5c9a:
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_6f5c50
fstp dword ptr [esp + 8]
jmp short loc_6f5c52
loc_6f5cab:
mov dword ptr [edi], 047C35000h
loc_6f5cb1:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp short loc_6f5cc9
mov al, 1
pop edi
pop ecx
ret 4
loc_6f5cc9:
xor al, al
pop edi
pop ecx
ret 4
.text ends
end
