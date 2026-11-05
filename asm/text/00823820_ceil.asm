.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _floor_1:near
extern sub_82872c:near
extern unk_887f90:byte
extern unk_887fa0:byte
extern unk_887fb0:byte
extern unk_887fc0:byte
extern unk_887fd0:byte
extern unk_c9c400:byte
public _ceil
public jnedef_0
public __ceil_pentium4
public return_x
public not_nan
public positive
public ret_zero
public ret_one
.text segment byte public use32 'CODE'
_ceil:
cmp dword ptr ds:[unk_c9c400], 0
je near ptr _floor_1
sub esp, 8
stmxcsr dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
and eax, 01F80h
cmp eax, 01F80h
jne short jnedef_0
fnstcw word ptr [esp]
mov ax, word ptr [esp]
and ax, 07Fh
cmp ax, 07Fh
jnedef_0:
lea esp, [esp + 8]
jne near ptr _floor_1
jmp short __ceil_pentium4
__ceil_pentium4:
movq xmm0, qword ptr [esp + 4]
db 066h,0Fh,028h,015h ; movapd xmm2, xmmword ptr [0x887fa0]
dd offset unk_887fa0
movapd xmm1, xmm0
movapd xmm7, xmm0
psrlq xmm0, 034h
movd eax, xmm0
db 066h,0Fh,054h,05h ; andpd xmm0, xmmword ptr [0x887fc0]
dd offset unk_887fc0
psubd xmm2, xmm0
psrlq xmm1, xmm2
test eax, 0800h
je short positive
cmp eax, 0BFFh
jl short ret_zero
psllq xmm1, xmm2
cmp eax, 0C32h
jg short return_x
movq qword ptr [esp + 4], xmm1
fld qword ptr [esp + 4]
ret
return_x:
ucomisd xmm7, xmm7
jnp short not_nan
mov edx, 03ECh
sub esp, 010h
mov dword ptr [esp + 0Ch], edx
mov edx, esp
add edx, 014h
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], edx
mov dword ptr [esp], edx
call near ptr sub_82872c
add esp, 010h
not_nan:
fld qword ptr [esp + 4]
ret
positive:
movq xmm0, qword ptr [esp + 4]
psllq xmm1, xmm2
movapd xmm3, xmm0
db 066h,0Fh,0C2h,0C1h,06h ; cmpnlepd xmm0, xmm1
cmp eax, 03FFh
jl short ret_one
cmp eax, 0432h
jg short return_x
db 066h,0Fh,054h,05h ; andpd xmm0, xmmword ptr [0x887f90]
dd offset unk_887f90
addsd xmm1, xmm0
movq qword ptr [esp + 4], xmm1
fld qword ptr [esp + 4]
ret
ret_zero:
fld qword ptr ds:[unk_887fd0]
ret
ret_one:
db 066h,0Fh,0C2h,01Dh ; cmpnlepd xmm3, xmmword ptr [0x887fb0]
dd offset unk_887fb0
db 06h
db 066h,0Fh,054h,01Dh ; andpd xmm3, xmmword ptr [0x887f90]
dd offset unk_887f90
movq qword ptr [esp + 4], xmm3
fld qword ptr [esp + 4]
ret
.text ends
end
