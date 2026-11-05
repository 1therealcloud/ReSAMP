.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer15ms_fOldTimeStepE:byte
extern unk_858c58:byte
public CTheScripts__IsVehicleStopped
public loc_486215
public loc_48621b
public loc_486235
.text segment byte public use32 'CODE'
CTheScripts__IsVehicleStopped:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 0D4h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[_ZN6CTimer15ms_fOldTimeStepE]
fnstsw ax
test ah, 5
jp short loc_486215
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
jmp short loc_48621b
loc_486215:
fld dword ptr ds:[_ZN6CTimer15ms_fOldTimeStepE]
loc_48621b:
fld dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jp short loc_486235
mov al, 1
ret
loc_486235:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
