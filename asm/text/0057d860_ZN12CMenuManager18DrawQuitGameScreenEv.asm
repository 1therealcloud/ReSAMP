.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RsEventHandler7RsEventPv:near
extern _ZN12CMenuManager12SaveSettingsEv:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager18DrawQuitGameScreenEv
.text segment byte public use32 'CODE'
_ZN12CMenuManager18DrawQuitGameScreenEv:
sub esp, 014h
push esi
mov esi, ecx
mov byte ptr [esi + 0B8h], 0
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0
fstp dword ptr [esp + 018h]
fild dword ptr ds:[unk_c17048]
push 0
push 0
lea ecx, [esp + 014h]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 024h], 0
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 0Ch]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
push 0
push 01Eh
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h
.text ends
end
