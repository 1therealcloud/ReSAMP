.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z17FindPlayerHeadingi:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar13MapLegendListE:byte
extern _ZN6CRadar16MapLegendCounterE:byte
extern _ZN6CRadar23DrawRotatingRadarSpriteEP9CSprite2dffff5CRGBA:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern __ftol2:near
extern unk_858fe4:byte
extern unk_858fe8:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85f100:byte
extern unk_8d0930:byte
extern unk_baa25c:byte
extern unk_baa358:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar20DrawYouAreHereSpriteEff
public loc_584994
public loc_5849b6
public loc_584a5a
.text segment byte public use32 'CODE'
_ZN6CRadar20DrawYouAreHereSpriteEff:
mov al, byte ptr ds:[unk_8d0930]
sub esp, 8
test al, al
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
je short loc_584994
mov edx, dword ptr ds:[unk_baa358]
mov ecx, eax
sub ecx, edx
cmp ecx, 01F4h
jbe short loc_5849b6
mov dword ptr ds:[unk_baa358], eax
mov byte ptr ds:[unk_8d0930], 0
jmp near ptr loc_584a5a
loc_584994:
mov ecx, dword ptr ds:[unk_baa358]
mov edx, eax
sub edx, ecx
cmp edx, 0C8h
jbe near ptr loc_584a5a
mov dword ptr ds:[unk_baa358], eax
mov byte ptr ds:[unk_8d0930], 1
loc_5849b6:
push 0
call near ptr _Z17FindPlayerHeadingi
fadd dword ptr ds:[_Pi]
add esp, 4
push 0FFh
push 0FFh
fstp dword ptr [esp + 8]
push 0FFh
push 0FFh
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd dword ptr ds:[unk_858fe4]
mov eax, dword ptr [eax]
fild dword ptr ds:[unk_c17048]
push eax
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858fe8]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
push eax
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858fe8]
call near ptr __ftol2
fld st(0)
fsin
mov ecx, dword ptr [esp + 8]
push eax
push ecx
sub esp, 8
fmul dword ptr ds:[unk_85f100]
fsubr dword ptr [esp + 028h]
fstp dword ptr [esp + 4]
fcos
fmul dword ptr ds:[unk_85f100]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp]
push offset unk_baa25c
call near ptr _ZN6CRadar23DrawRotatingRadarSpriteEP9CSprite2dffff5CRGBA
add esp, 01Ch
loc_584a5a:
mov ax, word ptr ds:[_ZN6CRadar16MapLegendCounterE]
movzx edx, ax
inc ax
mov word ptr [edx*2 + _ZN6CRadar13MapLegendListE], 3
mov word ptr ds:[_ZN6CRadar16MapLegendCounterE], ax
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
