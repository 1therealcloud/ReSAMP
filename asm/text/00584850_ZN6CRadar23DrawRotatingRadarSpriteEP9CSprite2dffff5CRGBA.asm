.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar10LimitToMapEPfS0_:near
extern _ZN9CSprite2d4DrawEffffffffRK5CRGBA:near
extern fZero:byte
extern unk_858c54:byte
extern unk_858fe4:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859ab0:byte
extern unk_ba67a1:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar23DrawRotatingRadarSpriteEP9CSprite2dffff5CRGBA
public loc_584896
public loc_5848b8
public loc_5848d0
.text segment byte public use32 'CODE'
_ZN6CRadar23DrawRotatingRadarSpriteEP9CSprite2dffff5CRGBA:
mov al, byte ptr ds:[unk_ba67a1]
sub esp, 024h
test al, al
je short loc_584896
fild dword ptr ds:[unk_c17044]
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 030h]
fmul dword ptr ds:[unk_859520]
push ecx
fmul dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
call near ptr _ZN6CRadar10LimitToMapEPfS0_
add esp, 8
loc_584896:
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
fsub dword ptr ds:[unk_859ab0]
xor eax, eax
test edx, edx
fild dword ptr [esp + 038h]
mov dword ptr [esp + 034h], eax
jge short loc_5848b8
fadd dword ptr ds:[unk_858c54]
loc_5848b8:
mov ecx, dword ptr [esp + 03Ch]
fild dword ptr [esp + 03Ch]
test ecx, ecx
jge short loc_5848d0
fadd dword ptr ds:[unk_858c54]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5848d0:
fild dword ptr [esp + 034h]
inc eax
cmp eax, 4
mov dword ptr [esp + 034h], eax
fmul dword ptr ds:[unk_858fe4]
fadd st(0), st(3)
fld st(0)
fsin
fxch st(1)
fcos
fld dword ptr ds:[fZero]
fmul st(0), st(1)
fadd st(0), st(2)
fmul st(0), st(4)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + eax*8 - 4]
fxch st(1)
fmul dword ptr ds:[fZero]
fsubr st(0), st(1)
fmul st(0), st(2)
fadd dword ptr [esp + 030h]
db 0D9h,05Ch,0C4h,00h ; fstp dword ptr [esp + eax*8]
fstp st(0)
jl short loc_5848d0
mov eax, dword ptr [esp + 010h]
fstp st(0)
mov ecx, dword ptr [esp + 0Ch]
fstp st(0)
lea edx, [esp + 040h]
fstp st(0)
push edx
mov edx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push eax
push ecx
mov ecx, dword ptr [esp + 04Ch]
call near ptr _ZN9CSprite2d4DrawEffffffffRK5CRGBA
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
