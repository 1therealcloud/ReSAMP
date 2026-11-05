.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
public loc_4d9db4
public loc_4d9dc6
public loc_4d9dd0
public loc_4d9de7
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [esp + 4]
push esi
mov si, word ptr [esp + 0Ch]
movsx eax, si
fcomp dword ptr [edx + eax*8 - 8]
lea ecx, [edx + eax*8]
fnstsw ax
test ah, 041h
jne short loc_4d9db4
fld dword ptr [ecx - 4]
pop esi
ret
loc_4d9db4:
fld dword ptr [esp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
jp short loc_4d9dc6
fld dword ptr [edx + 4]
pop esi
ret
loc_4d9dc6:
xor ecx, ecx
test si, si
jle short loc_4d9de7
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d9dd0:
movsx eax, cx
fld dword ptr [edx + eax*8]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
je short loc_4d9de7
inc ecx
cmp cx, si
jl short loc_4d9dd0
loc_4d9de7:
fld dword ptr [esp + 8]
movsx ecx, cx
fsub dword ptr [edx + ecx*8 - 8]
lea eax, [edx + ecx*8]
pop esi
fld dword ptr [eax]
fsub dword ptr [eax - 8]
fdivp st(1), st(0)
fld dword ptr [eax + 4]
fsub dword ptr [eax - 4]
fmulp st(1), st(0)
fadd dword ptr [eax - 4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
