.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern Camera:byte
extern _RwEngineInstance:byte
extern _Z14DefinedState2dv:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RsCameraShowRasterP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _ZN12CAudioEngine18ServiceLoadingTuneEf:near
extern _ZN14CLoadingScreen11m_FadeAlphaE:byte
extern _ZN14CLoadingScreen11m_aSplashesE:byte
extern _ZN14CLoadingScreen12RenderSplashEv:near
extern _ZN14CLoadingScreen16RenderLoadingBarEv:near
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE:byte
extern _ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE:byte
extern _ZN14CLoadingScreen9m_bActiveE:byte
extern _ZN14CLoadingScreen9m_bFadingE:byte
extern _ZN9CSprite2d6DeleteEv:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
extern _ZN9CTxdStore9RemoveTxdEi:near
extern __ftol2:near
extern aLoadscs:byte
extern g_currFurnitureId:byte
extern sniperZoomValue:byte
extern unk_858c54:byte
extern unk_858c80:byte
extern unk_859a3c:byte
public _ZN14CLoadingScreen16DoPCScreenChangeEjj
public loc_590ade
public loc_590ae4
public loc_590af0
public loc_590b38
public loc_590b3d
public loc_590b57
public loc_590b60
public loc_590b72
public loc_590b8e
public loc_590bb3
public loc_590bbb
public loc_590bca
public loc_590c0c
public loc_590c11
public loc_590c2b
public loc_590c7f
public loc_590c84
public loc_590c9e
public loc_590cc0
public loc_590ccb
public loc_590cf9
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen16DoPCScreenChangeEjj:
push ecx
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor ebx, ebx
cmp edi, ebx
mov byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], 1
je short loc_590ade
mov byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE], 1
jmp short loc_590ae4
loc_590ade:
inc dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
loc_590ae4:
mov esi, 014h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_590af0:
mov eax, dword ptr ds:[Camera]
push eax
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], bl
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_590b57
call near ptr _Z14DefinedState2dv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
cmp eax, ebx
jle short loc_590b3d
cmp byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], bl
je short loc_590b38
cmp eax, 1
je short loc_590b3d
loc_590b38:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_590b3d:
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_590b57:
dec esi
jne short loc_590af0
xor esi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_590b60:
test esi, esi
mov dword ptr [esp + 0Ch], esi
fild dword ptr [esp + 0Ch]
jge short loc_590b72
fadd dword ptr ds:[unk_858c54]
loc_590b72:
fmul dword ptr ds:[unk_858c80]
call near ptr __ftol2
cmp edi, ebx
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], al
jne short loc_590b8e
cmp byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], bl
je short loc_590bca
loc_590b8e:
cmp byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE], bl
je short loc_590bb3
movzx ecx, al
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fsubr dword ptr ds:[sniperZoomValue]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 014h]
jmp short loc_590bbb
loc_590bb3:
mov dword ptr [esp + 014h], 03F800000h
loc_590bbb:
mov edx, dword ptr [esp + 014h]
push edx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine18ServiceLoadingTuneEf
loc_590bca:
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_590c2b
call near ptr _Z14DefinedState2dv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
cmp eax, ebx
jle short loc_590c11
cmp byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], bl
je short loc_590c0c
cmp eax, 1
je short loc_590c11
loc_590c0c:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_590c11:
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_590c2b:
inc esi
cmp esi, 032h
jb near ptr loc_590b60
mov ecx, dword ptr ds:[Camera]
push ecx
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], 0FFh
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_590c9e
call near ptr _Z14DefinedState2dv
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
cmp eax, ebx
jle short loc_590c84
cmp byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], bl
je short loc_590c7f
cmp eax, 1
je short loc_590c84
loc_590c7f:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_590c84:
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_590c9e:
cmp edi, ebx
mov byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], bl
mov byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], bl
je short loc_590cf9
mov byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE], bl
mov esi, offset _ZN14CLoadingScreen11m_aSplashesE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_590cc0:
cmp dword ptr [esi], ebx
je short loc_590ccb
mov ecx, esi
call near ptr _ZN9CSprite2d6DeleteEv
loc_590ccb:
add esi, 4
cmp esi, offset g_currFurnitureId
jl short loc_590cc0
push offset aLoadscs
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 4
cmp esi, -1
je short loc_590cf9
push esi
call near ptr _ZN9CTxdStore9RemoveTxdEi
push esi
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
add esp, 8
loc_590cf9:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h
.text ends
end
