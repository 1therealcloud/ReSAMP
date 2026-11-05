.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern fZero:byte
extern sub_4d3a60:near
extern sub_4d41c0:near
public sub_6e3d10
public loc_6e3d5a
public loc_6e3d61
public loc_6e3d68
public loc_6e3d6f
public loc_6e3d76
public loc_6e3d7d
public loc_6e3d84
public loc_6e3d8b
public loc_6e3d8f
public loc_6e3dcc
public loc_6e3dd5
public loc_6e3dea
public loc_6e3deb
public loc_6e3e08
.text segment byte public use32 'CODE'
sub_6e3d10:
mov edx, dword ptr [esp + 8]
lea eax, [edx + edx*2]
fld dword ptr [ecx + eax*4 + 048h]
push edi
fld dword ptr [ecx + eax*4 + 044h]
lea edi, [ecx + eax*4 + 040h]
fld dword ptr [edi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 044h
fstp st(0)
db 0Fh,08Ah,09Eh,00h,00h,00h ; jp 0x6e3deb
cmp edx, 6
push esi
db 077h,038h ; ja 0x6e3d8b
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6e3e08]
dd offset loc_6e3e08
loc_6e3d5a:
mov esi, 0167h
jmp short loc_6e3d8f
loc_6e3d61:
mov esi, 0169h
jmp short loc_6e3d8f
loc_6e3d68:
mov esi, 016Bh
jmp short loc_6e3d8f
loc_6e3d6f:
mov esi, 0175h
jmp short loc_6e3d8f
loc_6e3d76:
mov esi, 0177h
jmp short loc_6e3d8f
loc_6e3d7d:
mov esi, 017Ah
jmp short loc_6e3d8f
loc_6e3d84:
mov esi, 017Bh
jmp short loc_6e3d8f
loc_6e3d8b:
mov esi, dword ptr [esp + 010h]
loc_6e3d8f:
push esi
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
push esi
push eax
call near ptr sub_4d3a60
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 4]
push eax
call near ptr sub_4d41c0
mov ax, word ptr [esi + 6]
add esp, 0Ch
test ax, ax
jle short loc_6e3dea
mov cl, byte ptr [esi + 4]
movsx eax, ax
shr cl, 1
dec eax
test cl, 1
je short loc_6e3dcc
mov ecx, dword ptr [esi + 8]
shl eax, 5
add eax, ecx
jmp short loc_6e3dd5
loc_6e3dcc:
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 8]
lea eax, [eax + edx*4]
loc_6e3dd5:
add eax, 014h
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_6e3dea:
pop esi
loc_6e3deb:
mov edx, dword ptr [edi]
mov eax, dword ptr [esp + 8]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
pop edi
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6e3e08:
dd offset loc_6e3d5a
dd offset loc_6e3d61
dd offset loc_6e3d68
dd offset loc_6e3d6f
dd offset loc_6e3d76
dd offset loc_6e3d7d
dd offset loc_6e3d84
nop
nop
nop
nop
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
