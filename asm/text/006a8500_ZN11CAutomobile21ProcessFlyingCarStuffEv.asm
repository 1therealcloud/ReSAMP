.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CVehicle13FlyingControlE12eFlightModelffff:near
extern fZero:byte
extern unk_969160:byte
public _ZN11CAutomobile21ProcessFlyingCarStuffEv
public loc_6a8512
public loc_6a8577
.text segment byte public use32 'CODE'
_ZN11CAutomobile21ProcessFlyingCarStuffEv:
mov al, byte ptr [ecx + 036h]
shr al, 3
test al, al
je short loc_6a8512
cmp al, 8
je short loc_6a8512
cmp al, 3
jne short loc_6a8577
loc_6a8512:
mov al, byte ptr ds:[unk_969160]
test al, al
je short loc_6a8577
fld dword ptr [ecx + 04Ch]
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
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
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6a8577
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6a8577
push 0C61C3FF6h
push 0C61C3FF6h
push 0C61C3FF6h
push 0C61C3FF6h
push 3
call near ptr _ZN8CVehicle13FlyingControlE12eFlightModelffff
loc_6a8577:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
