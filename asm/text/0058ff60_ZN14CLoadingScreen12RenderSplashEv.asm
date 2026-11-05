.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN14CLoadingScreen11m_FadeAlphaE:byte
extern _ZN14CLoadingScreen11m_aSplashesE:byte
extern _ZN14CLoadingScreen16m_bReadyToDeleteE:byte
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE:byte
extern _ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE:byte
extern _ZN14CLoadingScreen9m_bFadingE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern unk_bab358:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN14CLoadingScreen12RenderSplashEv
public loc_590004
public loc_590062
public loc_590085
public loc_59008f
public loc_5900a1
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen12RenderSplashEv:
sub esp, 018h
call near ptr _ZN9CSprite2d12InitPerFrameEv
mov eax, dword ptr ds:[unk_c17044]
mov ecx, dword ptr ds:[unk_c17048]
add eax, 5
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
add ecx, 5
push 0FFh
mov dword ptr [esp + 8], ecx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 8]
push 0FFh
push 0FFh
push 0FFh
fstp dword ptr [esp + 01Ch]
lea ecx, [esp + 010h]
mov dword ptr [esp + 018h], 0C0A00000h
mov dword ptr [esp + 024h], 0C0A00000h
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [edx + 020h]
mov al, byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE]
add esp, 8
test al, al
jne short loc_590004
mov al, byte ptr ds:[_ZN14CLoadingScreen16m_bReadyToDeleteE]
test al, al
jne near ptr loc_5900a1
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
lea ecx, [ecx*4 + _ZN14CLoadingScreen11m_aSplashesE]
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
add esp, 018h
ret
loc_590004:
mov ecx, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
lea eax, [esp + 0Ch]
push eax
lea ecx, [ecx*4 + _ZN14CLoadingScreen11m_aSplashesE]
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
mov al, byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE]
test al, al
jne short loc_590062
mov cl, byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE]
test cl, cl
jne short loc_590062
mov dl, byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE]
or cl, 0FFh
sub cl, dl
mov byte ptr [esp + 3], cl
mov ecx, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
lea eax, [esp + 0Ch]
push eax
lea ecx, [ecx*4 + unk_bab358]
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
add esp, 018h
ret
loc_590062:
test al, al
mov byte ptr [esp + 2], 0
mov byte ptr [esp + 1], 0
db 0C6h,044h,024h,00h,00h ; mov byte ptr [esp], 0
je short loc_590085
mov al, byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE]
or cl, 0FFh
sub cl, al
mov byte ptr [esp + 3], cl
jmp short loc_59008f
loc_590085:
mov dl, byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE]
mov byte ptr [esp + 3], dl
loc_59008f:
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
lea ecx, [esp + 0Ch]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_5900a1:
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
