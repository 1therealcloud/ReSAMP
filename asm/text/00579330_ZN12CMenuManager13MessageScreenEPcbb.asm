.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern RenderFontBuffer:near
extern _Z14DefinedState2dv:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _ZN12CMenuManager18SmallMessageScreenEPKc:near
extern _ZN5CFont12InitPerFrameEv:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern _ZN9CSprite2d16SetRecipNearClipEv:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager13MessageScreenEPcbb
public loc_5793a3
public loc_57941e
public loc_57942f
.text segment byte public use32 'CODE'
_ZN12CMenuManager13MessageScreenEPcbb:
mov al, byte ptr [esp + 0Ch]
sub esp, 010h
test al, al
push ebx
mov bl, byte ptr [esp + 01Ch]
push esi
mov esi, ecx
jne short loc_5793a3
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je near ptr loc_57942f
test bl, bl
je short loc_5793a3
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0
push 0
fstp dword ptr [esp + 01Ch]
fild dword ptr ds:[unk_c17048]
push 0
lea ecx, [esp + 034h]
mov dword ptr [esp + 018h], 0
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], 0
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 0Ch]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_5793a3:
call near ptr _ZN9CSprite2d16SetRecipNearClipEv
call near ptr _ZN9CSprite2d12InitPerFrameEv
call near ptr _ZN5CFont12InitPerFrameEv
call near ptr _Z14DefinedState2dv
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
test bl, bl
je short loc_57941e
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0
push 0
fstp dword ptr [esp + 01Ch]
fild dword ptr ds:[unk_c17048]
push 0
lea ecx, [esp + 034h]
mov dword ptr [esp + 018h], 0
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], 0
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 0Ch]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_57941e:
mov eax, dword ptr [esp + 01Ch]
push eax
mov ecx, esi
call near ptr _ZN12CMenuManager18SmallMessageScreenEPKc
call near ptr RenderFontBuffer
loc_57942f:
pop esi
pop ebx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
