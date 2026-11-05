.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh:near
extern _ZN5CFont11GetTextRectEP5CRectffPt:near
extern _ZN5CFont20ProcessCurrentStringEhffPt:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern fOne:byte
extern textDrawBoxColor:byte
extern unk_c71a61:byte
extern unk_c71a62:byte
extern unk_c71a7b:byte
extern unk_c71a7c:byte
extern unk_c71a84:byte
extern unk_c71ab4:byte
extern unk_c71ab5:byte
extern unk_c71ab6:byte
public _ZN5CFont11PrintStringEffPc
public loc_71a7e4
public loc_71a7f6
public loc_71a7fd
public loc_71a80c
.text segment byte public use32 'CODE'
_ZN5CFont11PrintStringEffPc:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 020h]
mov al, byte ptr [ebx]
cmp al, 02Ah
je near ptr loc_71a80c
test al, al
je near ptr loc_71a80c
mov al, byte ptr ds:[unk_c71a7b]
test al, al
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [esp + 020h]
je near ptr loc_71a7fd
mov al, byte ptr ds:[textDrawBoxColor]
mov cl, byte ptr ds:[unk_c71a61]
mov dl, byte ptr ds:[unk_c71a62]
push ebx
push esi
mov byte ptr ds:[unk_c71ab4], al
lea eax, [esp + 014h]
push edi
push eax
mov byte ptr ds:[unk_c71ab5], cl
mov byte ptr ds:[unk_c71ab6], dl
mov dword ptr [esp + 01Ch], 049742400h
mov dword ptr [esp + 028h], 049742400h
mov dword ptr [esp + 024h], 0C9742400h
mov dword ptr [esp + 020h], 0C9742400h
call near ptr _ZN5CFont11GetTextRectEP5CRectffPt
mov al, byte ptr ds:[unk_c71a7c]
add esp, 010h
test al, al
je short loc_71a7e4
fld dword ptr [esp + 010h]
mov ecx, dword ptr ds:[unk_c71a84]
fsub dword ptr ds:[fOne]
push 1
push 0
push ecx
fstp dword ptr [esp + 01Ch]
push 0
fld dword ptr [esp + 028h]
push 0
fadd dword ptr ds:[fOne]
lea edx, [esp + 020h]
push edx
mov ecx, offset FrontEndMenuManager
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 02Ch]
call near ptr _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh
jmp short loc_71a7f6
loc_71a7e4:
lea eax, [esp + 0Ch]
push offset unk_c71a84
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_71a7f6:
mov byte ptr ds:[unk_c71a7b], 0
loc_71a7fd:
push ebx
push esi
push edi
push 1
call near ptr _ZN5CFont20ProcessCurrentStringEhffPt
add esp, 010h
pop edi
pop esi
loc_71a80c:
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
