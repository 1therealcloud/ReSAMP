.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc:near
extern _ZN6CRadar13airstrip_blipE:byte
extern _ZN6CRadar15ClearActualBlipEi:near
extern _ZN6CRadar17airstrip_locationE:byte
extern _ZN6CRadar9ClearBlipEi:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern aCodeair:byte
extern airstrip_table:byte
extern unk_8d06e4:byte
extern unk_ba8704:byte
extern unk_ba8715:byte
public _ZN6CRadar18SetupAirstripBlipsEv
public loc_587d90
public loc_587dac
public loc_587db3
public loc_587dcc
public loc_587de5
public loc_587dfd
public loc_587e00
public loc_587e6c
public loc_587e9d
public loc_587ecc
public loc_587ece
public loc_587ef0
public loc_587efd
public loc_587f5a
public loc_587f9e
public loc_587fa8
.text segment byte public use32 'CODE'
_ZN6CRadar18SetupAirstripBlipsEv:
sub esp, 018h
push ebx
push ebp
push esi
push edi
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_587f5a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
mov edi, 4
add esp, 8
cmp ecx, edi
jne near ptr loc_587f5a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], 021Bh
je near ptr loc_587f5a
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 4
je near ptr loc_587ef0
lea ebx, [esp + 018h]
mov esi, offset airstrip_table
mov dword ptr [esp + 014h], edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_587d90:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_587dac
add ecx, 030h
mov dword ptr [esp + 010h], ecx
jmp short loc_587db3
loc_587dac:
add eax, 4
mov dword ptr [esp + 010h], eax
loc_587db3:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
lea ebp, [ecx + 030h]
jne short loc_587dcc
lea ebp, [eax + 4]
loc_587dcc:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_587de5
lea edi, [eax + 4]
loc_587de5:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_587dfd
lea eax, [ecx + 030h]
jmp short loc_587e00
loc_587dfd:
add eax, 4
loc_587e00:
fld dword ptr [esi + 4]
add esi, 010h
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 010h]
fld dword ptr [esi - 0Ch]
add ebx, 4
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [esi - 010h]
fsub dword ptr [eax]
mov eax, dword ptr [esp + 014h]
fld dword ptr [esi - 010h]
dec eax
fsub dword ptr [ebp]
mov dword ptr [esp + 014h], eax
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [ebx - 4]
jne near ptr loc_587d90
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_587e6c
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_587e6c
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_587e6c
xor bl, bl
jmp short loc_587ece
loc_587e6c:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_587e9d
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_587e9d
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_587e9d
mov bl, 1
jmp short loc_587ece
loc_587e9d:
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_587ecc
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_587ecc
fld dword ptr [esp + 020h]
mov bl, 2
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jnp short loc_587ece
loc_587ecc:
mov bl, 3
loc_587ece:
cmp byte ptr ds:[_ZN6CRadar17airstrip_locationE], bl
je short loc_587ef0
mov eax, dword ptr ds:[_ZN6CRadar13airstrip_blipE]
test eax, eax
je short loc_587efd
push eax
call near ptr _ZN6CRadar9ClearBlipEi
add esp, 4
mov byte ptr ds:[_ZN6CRadar17airstrip_locationE], bl
jmp short loc_587efd
loc_587ef0:
mov eax, dword ptr ds:[_ZN6CRadar13airstrip_blipE]
test eax, eax
jne near ptr loc_587fa8
loc_587efd:
movzx eax, byte ptr ds:[_ZN6CRadar17airstrip_locationE]
push offset aCodeair
shl eax, 4
mov ecx, dword ptr [eax + airstrip_table]
push 2
fld dword ptr [eax + unk_8d06e4]
push 0
sub esp, 0Ch
mov eax, ecx
mov edx, esp
mov dword ptr [edx], eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 038h], 0
mov eax, dword ptr [esp + 038h]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
push 8
mov dword ptr [edx + 8], eax
call near ptr _ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc
add esp, 01Ch
mov dword ptr ds:[_ZN6CRadar13airstrip_blipE], eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_587f5a:
mov eax, dword ptr ds:[_ZN6CRadar13airstrip_blipE]
test eax, eax
je short loc_587fa8
cmp eax, -1
je short loc_587f9e
mov edx, dword ptr ds:[_ZN6CRadar13airstrip_blipE]
and eax, 0FFFFh
mov ecx, eax
lea eax, [ecx + ecx*4]
shl eax, 3
shr edx, 010h
cmp dx, word ptr [eax + unk_ba8704]
jne short loc_587f9e
test byte ptr [eax + unk_ba8715], 2
je short loc_587f9e
cmp ecx, -1
je short loc_587f9e
push ecx
call near ptr _ZN6CRadar15ClearActualBlipEi
add esp, 4
loc_587f9e:
mov dword ptr ds:[_ZN6CRadar13airstrip_blipE], 0
loc_587fa8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
.text ends
end
