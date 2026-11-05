.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _max:near
extern _max_0:near
extern fAircraftMaxHeight:byte
extern fMaxHealthModifier:byte
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_858c84:byte
extern unk_858c98:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_858cdc:byte
extern unk_859978:byte
extern unk_85a700:byte
extern unk_8cde58:byte
extern unk_8cde5c:byte
extern unk_8cde60:byte
extern unk_8cde64:byte
extern unk_8cde68:byte
extern unk_8cde6c:byte
extern unk_8cde70:byte
extern unk_8cde74:byte
extern unk_8cde7c:byte
extern unk_8cde80:byte
extern unk_8cde84:byte
extern unk_8cde88:byte
extern unk_8cde8c:byte
extern unk_8cde90:byte
extern unk_8cde94:byte
extern unk_8cde98:byte
extern unk_8cde9c:byte
extern unk_8cdea0:byte
extern unk_8cdea4:byte
extern unk_8cdea8:byte
extern unk_8cdeac:byte
extern unk_8cdeb0:byte
extern unk_8cdeb4:byte
extern unk_8cdeb8:byte
extern unk_8cdebc:byte
extern unk_8cdec0:byte
extern unk_b790a0:byte
extern unk_b791a4:byte
extern unk_b791b4:byte
extern unk_b791b8:byte
extern unk_b793d4:byte
extern unk_b793d8:byte
extern unk_b793dc:byte
extern unk_b793e0:byte
public _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
public loc_559b0a
public loc_559b41
public loc_559bb3
public loc_559bfb
public loc_559c25
public loc_559c61
public loc_559cbc
public loc_559cbe
public loc_559cc5
public loc_559d62
public loc_559dc9
public loc_559de4
public loc_559e05
public loc_559e1a
public loc_559e23
public loc_559e4f
public loc_559e7b
public loc_559ea7
public loc_559ef2
public loc_559ef9
public loc_559f58
public loc_559f5c
.text segment byte public use32 'CODE'
_ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[fOne]
cmp eax, 0Fh
db 0Fh,087h,055h,04h,00h,00h ; ja 0x559f58
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x559f5c]
dd offset loc_559f5c
loc_559b0a:
fstp st(0)
fld dword ptr ds:[unk_b793d4]
fcomp dword ptr ds:[fAircraftMaxHeight]
fnstsw ax
test ah, 041h
je near ptr loc_559cbe
fld dword ptr ds:[unk_b793d4]
fcomp dword ptr ds:[unk_85a700]
fnstsw ax
test ah, 041h
je near ptr loc_559ef2
fld dword ptr ds:[fZero]
ret
loc_559b41:
fstp st(0)
push ecx
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fstp dword ptr [esp]
push 0
call near ptr _max_0
fmul dword ptr ds:[unk_8cdebc]
add esp, 8
fadd dword ptr ds:[fOne]
fld dword ptr ds:[unk_b793dc]
fsub dword ptr ds:[unk_8cdeb8]
fmul dword ptr ds:[unk_8cdeb4]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdeb8]
fdivp st(1), st(0)
faddp st(1), st(0)
fcom dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 5
jp near ptr loc_559f58
fstp st(0)
fld dword ptr ds:[unk_858cb0]
ret
loc_559bb3:
fstp st(0)
push ecx
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fstp dword ptr [esp]
push 0
call near ptr _max_0
fmul dword ptr ds:[unk_8cdeb0]
add esp, 8
fadd dword ptr ds:[fOne]
fld dword ptr ds:[unk_b793dc]
fsub dword ptr ds:[unk_8cdeb8]
fmul dword ptr ds:[unk_8cdeac]
loc_559bfb:
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdeb8]
fdivp st(1), st(0)
faddp st(1), st(0)
fcom dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 5
jp near ptr loc_559f58
fstp st(0)
fld dword ptr ds:[unk_858c98]
ret
loc_559c25:
fstp st(0)
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fmul dword ptr ds:[unk_8cdea8]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fadd dword ptr ds:[fOne]
fld dword ptr ds:[unk_b793dc]
fsub dword ptr ds:[unk_8cdeb8]
fmul dword ptr ds:[unk_8cdea4]
jmp short loc_559bfb
loc_559c61:
fstp st(0)
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fmul dword ptr ds:[unk_8cdea0]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fadd dword ptr ds:[fOne]
fld dword ptr ds:[unk_b793dc]
fsub dword ptr ds:[unk_8cdeb8]
fmul dword ptr ds:[unk_8cde9c]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdeb8]
fdivp st(1), st(0)
faddp st(1), st(0)
fcom dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne near ptr loc_559f58
loc_559cbc:
fstp st(0)
loc_559cbe:
fld dword ptr ds:[unk_858ca0]
ret
loc_559cc5:
fstp st(0)
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fmul dword ptr ds:[unk_8cde98]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fadd dword ptr ds:[fOne]
fld dword ptr ds:[unk_b793dc]
fsub dword ptr ds:[unk_8cdeb8]
fmul dword ptr ds:[unk_8cde94]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdeb8]
fdivp st(1), st(0)
faddp st(1), st(0)
fld dword ptr ds:[unk_b793d8]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_8cde90]
faddp st(1), st(0)
fild dword ptr ds:[unk_b791b8]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_8cde8c]
faddp st(1), st(0)
fcom dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je near ptr loc_559cbc
fcom dword ptr ds:[unk_858c84]
fnstsw ax
test ah, 5
jp near ptr loc_559f58
fstp st(0)
fld dword ptr ds:[unk_858c84]
ret
loc_559d62:
fstp st(0)
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fmul dword ptr ds:[unk_8cde88]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fadd dword ptr ds:[fOne]
fild dword ptr ds:[unk_b791b8]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_8cde84]
faddp st(1), st(0)
fcom dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je near ptr loc_559cbc
fcom dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp near ptr loc_559f58
fstp st(0)
fld dword ptr ds:[unk_858b8c]
ret
loc_559dc9:
fstp st(0)
fld dword ptr ds:[unk_b793d8]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_8cde80]
fadd dword ptr ds:[fTrainPlaneLODDistance]
ret
loc_559de4:
fstp st(0)
fild dword ptr ds:[unk_b791a4]
fadd dword ptr ds:[unk_b793d8]
fmul dword ptr ds:[unk_859978]
fmul dword ptr ds:[unk_8cde7c]
fadd dword ptr ds:[unk_858c4c]
ret
loc_559e05:
fstp st(0)
fld dword ptr ds:[unk_b793e0]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[fMaxHealthModifier]
ret
loc_559e1a:
fstp st(0)
fld dword ptr ds:[fMaxHealthModifier]
ret
loc_559e23:
fstp st(0)
push ecx
fild dword ptr ds:[unk_b791b4]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp]
push 03F800000h
call near ptr _max
fmul dword ptr ds:[unk_8cde74]
add esp, 8
fadd dword ptr ds:[fOne]
ret
loc_559e4f:
fstp st(0)
push ecx
fild dword ptr ds:[unk_b791b4]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp]
push 03F800000h
call near ptr _max
fmul dword ptr ds:[unk_8cde70]
add esp, 8
fadd dword ptr ds:[fOne]
ret
loc_559e7b:
fstp st(0)
push ecx
fild dword ptr ds:[unk_b791b4]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp]
push 03F800000h
call near ptr _max
fmul dword ptr ds:[unk_8cde6c]
add esp, 8
fadd dword ptr ds:[fOne]
ret
loc_559ea7:
fstp st(0)
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fmul dword ptr ds:[unk_8cde68]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fild dword ptr ds:[unk_b790a0]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_8cde64]
fadd dword ptr ds:[fOne]
faddp st(1), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_559f58
fstp st(0)
loc_559ef2:
fld dword ptr ds:[fOne]
ret
loc_559ef9:
fstp st(0)
fld dword ptr ds:[unk_b793d4]
fsub dword ptr ds:[unk_8cdec0]
fmul dword ptr ds:[unk_8cde60]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdec0]
fdivp st(1), st(0)
fadd dword ptr ds:[fOne]
fld dword ptr ds:[unk_b793dc]
fsub dword ptr ds:[unk_8cdeb8]
fmul dword ptr ds:[unk_8cde5c]
fld dword ptr ds:[unk_858c4c]
fsub dword ptr ds:[unk_8cdeb8]
fdivp st(1), st(0)
faddp st(1), st(0)
fcom dword ptr ds:[unk_8cde58]
fnstsw ax
test ah, 5
jp short loc_559f58
fstp st(0)
fld dword ptr ds:[unk_8cde58]
loc_559f58:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_559f5c:
dd offset loc_559b0a
dd offset loc_559b41
dd offset loc_559bb3
dd offset loc_559c25
dd offset loc_559c61
dd offset loc_559cc5
dd offset loc_559d62
dd offset loc_559dc9
dd offset loc_559de4
dd offset loc_559e05
dd offset loc_559e1a
dd offset loc_559e23
dd offset loc_559e4f
dd offset loc_559e7b
dd offset loc_559ea7
dd offset loc_559ef9
nop
nop
nop
nop
.text ends
end
