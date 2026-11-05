.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z14DefinedState2dv:near
extern _ZN12CAudioEngine23IsRadioRetuneInProgressEv:near
extern _ZN12CMenuManager14DrawBackgroundEv:near
extern _ZN12CMenuManager23SetFrontEndRenderStatesEv:near
extern _ZN5CFont12InitPerFrameEv:near
extern _ZN5CFont12SetAlphaFadeEf:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern unk_8ce012:byte
public _ZN12CMenuManager12DrawFrontEndEv
public loc_57c2dd
public loc_57c2fd
public loc_57c321
public loc_57c329
.text segment byte public use32 'CODE'
_ZN12CMenuManager12DrawFrontEndEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 032h]
test al, al
jne near ptr loc_57c329
push 0437F0000h
call near ptr _ZN5CFont12SetAlphaFadeEf
add esp, 4
call near ptr _ZN9CSprite2d12InitPerFrameEv
call near ptr _ZN5CFont12InitPerFrameEv
call near ptr _Z14DefinedState2dv
mov ecx, esi
call near ptr _ZN12CMenuManager23SetFrontEndRenderStatesEv
mov ecx, offset AudioEngine
mov byte ptr [esi + 01AE9h], 1
call near ptr _ZN12CAudioEngine23IsRadioRetuneInProgressEv
test al, al
je short loc_57c2dd
mov byte ptr [esi + 01AE9h], 0
loc_57c2dd:
cmp byte ptr [esi + 015Dh], 02Ah
jne short loc_57c2fd
mov dl, byte ptr [esi + 0E9h]
test dl, dl
sete al
dec al
and al, 0F9h
add al, 029h
mov byte ptr [esi + 015Dh], al
loc_57c2fd:
mov eax, dword ptr [esi + 054h]
test eax, eax
jne short loc_57c321
movsx ecx, byte ptr [esi + 015Dh]
imul ecx, ecx, 0E2h
cmp byte ptr [ecx + unk_8ce012], 1
jne short loc_57c321
mov dword ptr [esi + 054h], 1
loc_57c321:
mov ecx, esi
pop esi
jmp near ptr _ZN12CMenuManager14DrawBackgroundEv
loc_57c329:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
