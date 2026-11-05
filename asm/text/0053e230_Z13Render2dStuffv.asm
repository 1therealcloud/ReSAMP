.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern RenderFontBuffer:near
extern TheCamera:byte
extern _RwEngineInstance:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CSpecialFX11Render2DFXsEv:near
extern _ZN12CAudioEngine23DisplayRadioStationNameEv:near
extern _ZN12CUserDisplay10OnscnTimerE:byte
extern _ZN14COnscreenTimer17ProcessForDisplayEv:near
extern _ZN4CHud4DrawEv:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN7CCamera24DrawBordersForWideScreenEv:near
extern _ZN7CDarkel12DrawMessagesEv:near
extern _ZN7CReplay7DisplayEv:near
extern _ZN8CGarages13PrintMessagesEv:near
extern _ZN8CPickups16RenderPickUpTextEv:near
extern _ZN9CMessages7DisplayEh:near
extern _ZN9CPopCycle7DisplayEv:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern unk_858f98:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85a994:byte
extern unk_863b34:byte
extern unk_b6f065:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_ba6793:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _Z13Render2dStuffv
public loc_53e2b9
public loc_53e2db
public loc_53e2df
public loc_53e319
public loc_53e31b
public loc_53e329
public loc_53e3cf
public loc_53e42e
public loc_53e4f5
.text segment byte public use32 'CODE'
_Z13Render2dStuffv:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 018h
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [eax + 020h]
add esp, 038h
call near ptr _ZN7CReplay7DisplayEv
call near ptr _ZN9CPopCycle7DisplayEv
call near ptr _ZN8CPickups16RenderPickUpTextEv
mov al, byte ptr ds:[unk_b6f065]
test al, al
je short loc_53e2b9
mov al, byte ptr ds:[unk_ba6793]
test al, al
jne short loc_53e2b9
mov ecx, offset TheCamera
call near ptr _ZN7CCamera24DrawBordersForWideScreenEv
loc_53e2b9:
push esi
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_53e2db
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov esi, dword ptr [ecx + eax*1 + 05A0h]
jmp short loc_53e2df
loc_53e2db:
mov esi, dword ptr [esp + 8]
loc_53e2df:
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
mov ax, word ptr [edx + unk_b6f1a8]
xor cl, cl
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_53e319
db 066h,03Dh,027h,00h ; cmp ax, 0x27
je short loc_53e319
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_53e319
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je short loc_53e319
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je short loc_53e319
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
jne short loc_53e31b
loc_53e319:
mov cl, 1
loc_53e31b:
cmp esi, 022h
je short loc_53e329
cmp esi, 013h
jne near ptr loc_53e4f5
loc_53e329:
test cl, cl
je near ptr loc_53e4f5
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
fild dword ptr ds:[unk_c17044]
mov eax, dword ptr ds:[unk_c17048]
cdq
sub eax, edx
sar eax, 1
cmp esi, 013h
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 0Ch], 0
jne short loc_53e3cf
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
lea eax, [esp + 4]
fild dword ptr ds:[unk_c17048]
push eax
lea ecx, [esp + 010h]
push ecx
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85a994]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
cdq
fmul st(0), st(1)
sub eax, edx
sar eax, 1
fmul dword ptr ds:[unk_858f98]
mov dword ptr [esp + 010h], eax
fiadd dword ptr [esp + 010h]
lea edx, [esp + 0Ch]
push edx
lea eax, [esp + 018h]
push eax
jmp short loc_53e42e
loc_53e3cf:
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
lea ecx, [esp + 4]
fild dword ptr ds:[unk_c17048]
push ecx
lea edx, [esp + 010h]
push edx
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_863b34]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
cdq
fmul st(0), st(1)
sub eax, edx
sar eax, 1
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_863b34]
lea eax, [esp + 0Ch]
fiadd dword ptr [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
loc_53e42e:
fstp dword ptr [esp + 028h]
fild dword ptr ds:[unk_c17044]
mov dword ptr [esp + 01Ch], 0
fstp dword ptr [esp + 024h]
fstp dword ptr [esp + 020h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
mov eax, dword ptr ds:[unk_c17044]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 018h], eax
add esp, 010h
fild dword ptr [esp + 8]
lea edx, [esp + 4]
fild dword ptr ds:[unk_c17044]
push edx
lea eax, [esp + 010h]
push eax
fmul dword ptr ds:[unk_859520]
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 020h], 0
fmul dword ptr ds:[unk_863b34]
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fild dword ptr ds:[unk_c17048]
fstp dword ptr [esp + 018h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
mov eax, dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
cdq
fmul st(0), st(1)
sub eax, edx
sar eax, 1
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_863b34]
lea ecx, [esp + 0Ch]
fiadd dword ptr [esp + 010h]
push ecx
lea edx, [esp + 018h]
push edx
mov dword ptr [esp + 028h], 0
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17048]
fstp dword ptr [esp + 020h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 010h
loc_53e4f5:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine23DisplayRadioStationNameEv
call near ptr _ZN4CHud4DrawEv
call near ptr _ZN10CSpecialFX11Render2DFXsEv
mov ecx, offset _ZN12CUserDisplay10OnscnTimerE
call near ptr _ZN14COnscreenTimer17ProcessForDisplayEv
push 1
call near ptr _ZN9CMessages7DisplayEh
add esp, 4
call near ptr _ZN7CDarkel12DrawMessagesEv
call near ptr _ZN8CGarages13PrintMessagesEv
pop esi
add esp, 018h
jmp near ptr RenderFontBuffer
.text ends
end
