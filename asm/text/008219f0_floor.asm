.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _floor_0:near
extern sub_82872c:near
extern unk_887dd0:byte
extern unk_887de0:byte
extern unk_887df0:byte
extern unk_887e00:byte
extern unk_887e10:byte
extern unk_c9c400:byte
public _floor
public loc_821a24
public loc_821a30
public loc_821a83
public loc_821aad
public loc_821ab2
public loc_821aea
public loc_821aed
.text segment byte public use32 'CODE'
_floor:
cmp dword ptr ds:[unk_c9c400], 0
je near ptr _floor_0
sub esp, 8
stmxcsr dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
and eax, 01F80h
cmp eax, 01F80h
jne short loc_821a24
fnstcw word ptr [esp]
mov ax, word ptr [esp]
and ax, 07Fh
cmp ax, 07Fh
loc_821a24:
lea esp, [esp + 8]
jne near ptr _floor_0
jmp short loc_821a30
loc_821a30:
movq xmm0, qword ptr [esp + 4]
db 066h,0Fh,028h,015h ; movapd xmm2, xmmword ptr [0x887de0]
dd offset unk_887de0
movapd xmm1, xmm0
movapd xmm7, xmm0
psrlq xmm0, 034h
movd eax, xmm0
db 066h,0Fh,054h,05h ; andpd xmm0, xmmword ptr [0x887e10]
dd offset unk_887e10
psubd xmm2, xmm0
psrlq xmm1, xmm2
test eax, 0800h
jne short loc_821ab2
cmp eax, 03FFh
jl short loc_821aea
psllq xmm1, xmm2
cmp eax, 0432h
jg short loc_821a83
movq qword ptr [esp + 4], xmm1
fld qword ptr [esp + 4]
ret
loc_821a83:
ucomisd xmm7, xmm7
jnp short loc_821aad
mov edx, 03EDh
sub esp, 010h
mov dword ptr [esp + 0Ch], edx
mov edx, esp
add edx, 014h
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], edx
mov dword ptr [esp], edx
call near ptr sub_82872c
add esp, 010h
loc_821aad:
fld qword ptr [esp + 4]
ret
loc_821ab2:
movq xmm0, qword ptr [esp + 4]
psllq xmm1, xmm2
movapd xmm3, xmm0
db 066h,0Fh,0C2h,0C1h,01h ; cmpltpd xmm0, xmm1
cmp eax, 0BFFh
jl short loc_821aed
cmp eax, 0C32h
jg short loc_821a83
db 066h,0Fh,054h,05h ; andpd xmm0, xmmword ptr [0x887dd0]
dd offset unk_887dd0
subsd xmm1, xmm0
movq qword ptr [esp + 4], xmm1
fld qword ptr [esp + 4]
ret
loc_821aea:
fldz
ret
loc_821aed:
db 066h,0Fh,0C2h,01Dh ; cmpltpd xmm3, xmmword ptr [0x887e00]
dd offset unk_887e00
db 01h
db 066h,0Fh,056h,01Dh ; orpd xmm3, xmmword ptr [0x887e00]
dd offset unk_887e00
db 066h,0Fh,054h,01Dh ; andpd xmm3, xmmword ptr [0x887df0]
dd offset unk_887df0
movq qword ptr [esp + 4], xmm3
fld qword ptr [esp + 4]
ret
.text ends
end
