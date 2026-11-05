.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont12SetAlphaFadeEf:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14LoadFontValuesEv:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont16SetSlantRefPointEff:near
extern _ZN5CFont18SetBackgroundColorE5CRGBA:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont6SpriteE:byte
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetSlantEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d10SetTextureEPcS0_:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _ZN9CTxdStore6AddRefEi:near
extern _ZN9CTxdStore7LoadTxdEiPKc:near
extern aDown:byte
extern aDowna:byte
extern aFont1:byte
extern aFont1m:byte
extern aFont2:byte
extern aFont2m:byte
extern aFonts:byte
extern aLeft:byte
extern aLefta:byte
extern aModelsFonts_tx:byte
extern aModelsPcbtns_t:byte
extern aPs2btns:byte
extern aRight:byte
extern aRighta:byte
extern aUp:byte
extern aUpa:byte
extern unk_c17044:byte
extern unk_c71ad4:byte
extern unk_c71adc:byte
extern unk_c71ae0:byte
extern unk_c71ae4:byte
extern unk_c71ae8:byte
public _ZN5CFont10InitialiseEv
.text segment byte public use32 'CODE'
_ZN5CFont10InitialiseEv:
push ecx
push esi
push offset aFonts
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
mov esi, eax
push offset aModelsFonts_tx
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 014h
push offset aFont2m
push offset aFont2
mov ecx, offset _ZN5CFont6SpriteE
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
push offset aFont1m
push offset aFont1
mov ecx, offset unk_c71ad4
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
call near ptr _ZN5CFont14LoadFontValuesEv
push 03F800000h
push 03F800000h
call near ptr _ZN5CFont8SetScaleEf
fild dword ptr ds:[unk_c17044]
add esp, 8
push 0
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont16SetSlantRefPointEff
push 0
call near ptr _ZN5CFont8SetSlantEf
add esp, 0Ch
push 0
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont10SetJustifyEh
fild dword ptr ds:[unk_c17044]
add esp, 8
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
add esp, 0Ch
push 080h
push 080h
push 080h
push 080h
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont18SetBackgroundColorE5CRGBA
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
call near ptr _ZN5CFont12SetFontStyleEh
push 0
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 0437F0000h
call near ptr _ZN5CFont12SetAlphaFadeEf
push 0
call near ptr _ZN5CFont21SetDropShadowPositionEa
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
push offset aPs2btns
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
mov esi, eax
push offset aModelsPcbtns_t
push esi
call near ptr _ZN9CTxdStore7LoadTxdEiPKc
push esi
call near ptr _ZN9CTxdStore6AddRefEi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
add esp, 02Ch
push offset aUpa
push offset aUp
mov ecx, offset unk_c71adc
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
push offset aDowna
push offset aDown
mov ecx, offset unk_c71ae0
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
push offset aLefta
push offset aLeft
mov ecx, offset unk_c71ae4
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
push offset aRighta
push offset aRight
mov ecx, offset unk_c71ae8
call near ptr _ZN9CSprite2d10SetTextureEPcS0_
pop esi
add esp, 4
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
