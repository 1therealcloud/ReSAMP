.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_ba67a1:byte
public _ZN6CRadar15LimitRadarPointER9CVector2D
public loc_583313
public loc_58334d
.text segment byte public use32 'CODE'
_ZN6CRadar15LimitRadarPointER9CVector2D:
mov al, byte ptr ds:[unk_ba67a1]
test al, al
je short loc_583313
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
ret
loc_583313:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_58334d
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fmul dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
loc_58334d:
ret
db 090h,090h
.text ends
end
