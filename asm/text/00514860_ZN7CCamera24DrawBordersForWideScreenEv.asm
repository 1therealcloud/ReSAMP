.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN7CCamera13GetScreenRectER5CRect:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN7CCamera24DrawBordersForWideScreenEv
public loc_51488c
public loc_514896
.text segment byte public use32 'CODE'
_ZN7CCamera24DrawBordersForWideScreenEv:
sub esp, 024h
lea eax, [esp + 014h]
push eax
mov dword ptr [esp + 024h], 049742400h
mov dword ptr [esp + 01Ch], 0C9742400h
call near ptr _ZN7CCamera13GetScreenRectER5CRect
mov eax, dword ptr [ecx + 090h]
test eax, eax
je short loc_51488c
cmp eax, 2
jne short loc_514896
loc_51488c:
mov dword ptr [ecx + 0A4h], 050h
loc_514896:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [ecx + 020h]
mov eax, dword ptr ds:[unk_c17044]
mov edx, dword ptr [esp + 020h]
add esp, 8
push 0FFh
add eax, 5
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
push 0
push 0
fstp dword ptr [esp + 018h]
push 0
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], 0C0A00000h
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 018h], 0C0A00000h
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 8]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
mov edx, dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
mov ecx, dword ptr [esp + 028h]
add edx, 5
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
add esp, 8
push 0FFh
add eax, 5
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
push 0
push 0
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp + 018h]
push 0
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], 0C0A00000h
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 8]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 02Ch
ret
.text ends
end
