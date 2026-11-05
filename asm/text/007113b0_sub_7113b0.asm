.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern g_fx:byte
extern sub_710d50:near
extern unk_b7c4e8:byte
extern unk_c17044:byte
extern unk_c17048:byte
public sub_7113b0
public loc_7113d0
public loc_7113d6
.text segment byte public use32 'CODE'
sub_7113b0:
sub esp, 018h
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jl short loc_7113d0
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
cmp dword ptr [ecx + 014h], 020h
jge short loc_7113d6
loc_7113d0:
xor al, al
add esp, 018h
ret
loc_7113d6:
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 015h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push -1
push 01Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push -1
push 01Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 8
push 019h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 016h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 017h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 018h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 01Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 7
push 017h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 3
push 014h
call dword ptr [ecx + 020h]
add esp, 010h
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
call near ptr sub_710d50
mov edx, dword ptr ds:[_RwEngineInstance]
push 8
push 017h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [eax + 020h]
add esp, 014h
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
call near ptr sub_710d50
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 015h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 7
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 044h
push 1
push 015h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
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
push 1
push 7
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
push 1
mov ecx, dword ptr ds:[_RwEngineInstance]
push 014h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 1
push 01Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 4
push 019h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 016h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 017h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 018h
call dword ptr [eax + 020h]
add esp, 028h
call near ptr _ZN9CSprite2d12InitPerFrameEv
push 032h
push 0
push 0
push 0
lea ecx, [esp + 010h]
call near ptr _ZN5CRGBAC2Ehhhh
fild dword ptr ds:[unk_c17044]
movzx edx, byte ptr [esp + 3]
mov ecx, dword ptr ds:[unk_b7c4e8]
imul ecx, edx
sar ecx, 8
db 08Dh,044h,024h,00h ; lea eax, [esp]
fstp dword ptr [esp + 010h]
mov byte ptr [esp + 3], cl
fild dword ptr ds:[unk_c17048]
push eax
lea ecx, [esp + 0Ch]
push ecx
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 015h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 7
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [ecx + 020h]
add esp, 038h
mov al, 1
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
