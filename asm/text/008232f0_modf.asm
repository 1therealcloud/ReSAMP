.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82872c:near
extern sub_82b328:near
extern unk_887f10:byte
extern unk_887f20:byte
extern unk_887f30:byte
extern unk_887f40:byte
extern unk_c9c400:byte
public _modf
public jnedef
public __modf_pentium4
public ret_z
public ret_xm
public return
public ret_inf_nan
public CALL_LIBM_ERROR
.text segment byte public use32 'CODE'
_modf:
cmp dword ptr ds:[unk_c9c400], 0
je near ptr sub_82b328
sub esp, 8
stmxcsr dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
and eax, 01F80h
cmp eax, 01F80h
jne short jnedef
fnstcw word ptr [esp]
mov ax, word ptr [esp]
and ax, 07Fh
cmp ax, 07Fh
jnedef:
lea esp, [esp + 8]
jne near ptr sub_82b328
jmp short __modf_pentium4
__modf_pentium4:
movq xmm0, qword ptr [esp + 4]
db 066h,0Fh,028h,015h ; movapd xmm2, xmmword ptr [0x887f20]
dd offset unk_887f20
movapd xmm3, xmm0
movapd xmm1, xmm0
movapd xmm4, xmm0
movapd xmm6, xmm0
psllq xmm0, 1
psrlq xmm0, 035h
psrlq xmm3, 034h
db 066h,0Fh,054h,025h ; andpd xmm4, xmmword ptr [0x887f30]
dd offset unk_887f30
movd eax, xmm0
psubd xmm2, xmm0
mov ecx, dword ptr [esp + 0Ch]
psrlq xmm1, xmm2
psllq xmm1, xmm2
movd edx, xmm3
cmp eax, 03FFh
jl short ret_z
cmp eax, 0432h
jg short ret_xm
movq qword ptr [ecx], xmm1
subsd xmm6, xmm1
orpd xmm6, xmm4
movq qword ptr [esp + 4], xmm6
fld qword ptr [esp + 4]
ret
ret_z:
movq qword ptr [ecx], xmm4
fld qword ptr [esp + 4]
ret
ret_xm:
cmp eax, 07FFh
movq xmm0, qword ptr [esp + 4]
je short ret_inf_nan
movq qword ptr [ecx], xmm0
cmp edx, 0800h
fldz
jl short return
fchs
return:
ret
ret_inf_nan:
movapd xmm1, xmm0
addsd xmm0, xmm0
movq qword ptr [ecx], xmm0
db 066h,0Fh,054h,05h ; andpd xmm0, xmmword ptr [0x887f10]
dd offset unk_887f10
db 066h,0Fh,0C2h,05h ; cmpneqpd xmm0, xmmword ptr [0x887f40]
dd offset unk_887f40
db 04h
pextrw eax, xmm0, 0
andpd xmm0, xmm1
orpd xmm0, xmm4
mov edx, 03EFh
cmp eax, 0
jne short CALL_LIBM_ERROR
movq qword ptr [esp + 4], xmm0
fld qword ptr [esp + 4]
ret
CALL_LIBM_ERROR:
sub esp, 01Ch
movlpd qword ptr [esp + 010h], xmm0
mov dword ptr [esp + 0Ch], edx
mov edx, esp
add edx, 010h
mov dword ptr [esp + 8], edx
add edx, 018h
mov dword ptr [esp + 4], edx
sub edx, 8
mov dword ptr [esp], edx
call near ptr sub_82872c
fld qword ptr [esp + 010h]
add esp, 01Ch
ret
.text ends
end
