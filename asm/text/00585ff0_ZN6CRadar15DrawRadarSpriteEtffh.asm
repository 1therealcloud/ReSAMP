.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar10LimitToMapEPfS0_:near
extern _ZN6CRadar15DisplayThisBlipEia:near
extern _ZN6CRadar16RadarBlipSpritesE:byte
extern _ZN6CRadar19AddBlipToLegendListEhi:near
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern __ftol2:near
extern unk_858c54:byte
extern unk_859000:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_ba67a1:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar15DrawRadarSpriteEtffh
public loc_586036
public loc_586095
public loc_5860b1
public loc_586107
.text segment byte public use32 'CODE'
_ZN6CRadar15DrawRadarSpriteEtffh:
mov al, byte ptr ds:[unk_ba67a1]
sub esp, 010h
test al, al
je short loc_586036
fild dword ptr ds:[unk_c17044]
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
push ecx
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
call near ptr _ZN6CRadar10LimitToMapEPfS0_
add esp, 8
loc_586036:
fild dword ptr ds:[unk_c17044]
push ebx
push esi
push edi
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
fild dword ptr ds:[unk_c17048]
mov edi, eax
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
movzx esi, word ptr [esp + 020h]
push -063h
push esi
mov ebx, eax
call near ptr _ZN6CRadar15DisplayThisBlipEia
add esp, 8
test al, al
je near ptr loc_586107
test edi, edi
mov dword ptr [esp + 020h], edi
fild dword ptr [esp + 020h]
jge short loc_586095
fadd dword ptr ds:[unk_858c54]
loc_586095:
test ebx, ebx
fld dword ptr [esp + 024h]
fsub st(0), st(1)
mov dword ptr [esp + 020h], ebx
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 020h]
jge short loc_5860b1
fadd dword ptr ds:[unk_858c54]
loc_5860b1:
fld dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
fsub st(0), st(1)
push edx
push 0FFh
push 0FFh
fstp dword ptr [esp + 024h]
fxch st(1)
push 0FFh
fadd dword ptr [esp + 034h]
lea ecx, [esp + 030h]
fstp dword ptr [esp + 024h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 010h]
push eax
lea ecx, [esi*4 + _ZN6CRadar16RadarBlipSpritesE]
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
push esi
push 0
call near ptr _ZN6CRadar19AddBlipToLegendListEhi
add esp, 8
loc_586107:
pop edi
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h
.text ends
end
