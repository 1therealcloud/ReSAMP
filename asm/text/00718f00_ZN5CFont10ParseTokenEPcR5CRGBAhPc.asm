.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN5CFont7NewLineE:byte
extern _ZN5CFont9PS2SymbolE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CRGBAaSERKS_:near
extern __ftol2:near
extern _max:near
extern unk_858ce8:byte
public _ZN5CFont10ParseTokenEPcR5CRGBAhPc
public loc_718f28
public loc_718f41
public loc_718f53
public loc_718f68
public loc_718f83
public loc_718f9e
public loc_718fb9
public loc_719063
public loc_719085
public loc_7190a7
public loc_7190c9
public loc_7190eb
public loc_7190f4
public loc_7190fd
public loc_719106
public loc_71910f
public loc_719118
public loc_719121
public loc_71912a
public loc_719133
public loc_71913c
public loc_719145
public loc_71914e
public loc_719157
public loc_719160
public loc_719169
public loc_719170
public loc_719171
public loc_719176
public loc_71917e
public loc_719189
public loc_719190
public loc_7191f4
.text segment byte public use32 'CODE'
_ZN5CFont10ParseTokenEPcR5CRGBAhPc:
sub esp, 020h
push edi
mov edi, dword ptr [esp + 028h]
movzx eax, byte ptr [edi + 1]
inc edi
add eax, -03Ch
cmp eax, 03Dh
db 0Fh,087h,058h,02h,00h,00h ; ja 0x719171
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x7191f4]
dd offset loc_7191f4
push esi
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x719190]
dd offset loc_719190
loc_718f28:
mov al, byte ptr [esp + 034h]
test al, al
jne short loc_718f53
mov esi, dword ptr [esp + 030h]
xor ecx, ecx
mov cl, byte ptr [esi + 3]
lea edx, [esp + 02Ch]
push ecx
push 0
push edx
loc_718f41:
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
push eax
mov ecx, esi
call near ptr _ZN5CRGBAaSERKS_
loc_718f53:
mov eax, dword ptr [esp + 038h]
test eax, eax
je near ptr loc_719170
mov cl, byte ptr [edi]
mov byte ptr [eax], cl
jmp near ptr loc_719170
loc_718f68:
mov al, byte ptr [esp + 034h]
test al, al
jne short loc_718f53
mov esi, dword ptr [esp + 030h]
xor edx, edx
mov dl, byte ptr [esi + 3]
lea eax, [esp + 8]
push edx
push 1
push eax
jmp short loc_718f41
loc_718f83:
mov al, byte ptr [esp + 034h]
test al, al
jne short loc_718f53
mov esi, dword ptr [esp + 030h]
xor edx, edx
mov dl, byte ptr [esi + 3]
lea eax, [esp + 0Ch]
push edx
push 2
push eax
jmp short loc_718f41
loc_718f9e:
mov al, byte ptr [esp + 034h]
test al, al
jne short loc_718f53
mov esi, dword ptr [esp + 030h]
xor edx, edx
mov dl, byte ptr [esi + 3]
lea eax, [esp + 010h]
push edx
push 4
push eax
jmp short loc_718f41
loc_718fb9:
mov al, byte ptr [esp + 034h]
test al, al
jne short loc_718f53
mov esi, dword ptr [esp + 030h]
movzx edx, byte ptr [esi]
mov dword ptr [esp + 02Ch], edx
push ebx
fild dword ptr [esp + 030h]
push ebp
push 0437F0000h
push ecx
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp]
call near ptr _max
add esp, 8
call near ptr __ftol2
mov ebx, eax
movzx eax, byte ptr [esi + 1]
mov dword ptr [esp + 034h], eax
push 0437F0000h
fild dword ptr [esp + 038h]
push ecx
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp]
call near ptr _max
add esp, 8
call near ptr __ftol2
movzx ecx, byte ptr [esi + 2]
mov dword ptr [esp + 034h], ecx
push 0437F0000h
fild dword ptr [esp + 038h]
push ecx
mov ebp, eax
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp]
call near ptr _max
add esp, 8
call near ptr __ftol2
xor edx, edx
mov dl, byte ptr [esi + 3]
lea ecx, [esp + 01Ch]
push edx
push eax
push ebp
push ebx
call near ptr _ZN5CRGBAC2Ehhhh
push eax
mov ecx, esi
call near ptr _ZN5CRGBAaSERKS_
pop ebp
pop ebx
jmp near ptr loc_718f53
loc_719063:
mov al, byte ptr [esp + 034h]
test al, al
jne near ptr loc_718f53
mov esi, dword ptr [esp + 030h]
xor edx, edx
mov dl, byte ptr [esi + 3]
lea eax, [esp + 018h]
push edx
push 0Bh
push eax
jmp near ptr loc_718f41
loc_719085:
mov al, byte ptr [esp + 034h]
test al, al
jne near ptr loc_718f53
mov esi, dword ptr [esp + 030h]
xor edx, edx
mov dl, byte ptr [esi + 3]
lea eax, [esp + 01Ch]
push edx
push 7
push eax
jmp near ptr loc_718f41
loc_7190a7:
mov al, byte ptr [esp + 034h]
test al, al
jne near ptr loc_718f53
mov esi, dword ptr [esp + 030h]
xor edx, edx
mov dl, byte ptr [esi + 3]
lea eax, [esp + 020h]
push edx
push 5
push eax
jmp near ptr loc_718f41
loc_7190c9:
mov al, byte ptr [esp + 034h]
test al, al
jne near ptr loc_718f53
mov esi, dword ptr [esp + 030h]
xor edx, edx
mov dl, byte ptr [esi + 3]
lea eax, [esp + 024h]
push edx
push 4
push eax
jmp near ptr loc_718f41
loc_7190eb:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 7
jmp short loc_719170
loc_7190f4:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 8
jmp short loc_719170
loc_7190fd:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 6
jmp short loc_719170
loc_719106:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 5
jmp short loc_719170
loc_71910f:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 3
jmp short loc_719170
loc_719118:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 4
jmp short loc_719170
loc_719121:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 1
jmp short loc_719170
loc_71912a:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 2
jmp short loc_719170
loc_719133:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 9
jmp short loc_719170
loc_71913c:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 0Ah
jmp short loc_719170
loc_719145:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 0Bh
jmp short loc_719170
loc_71914e:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 0Ch
jmp short loc_719170
loc_719157:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 0Dh
jmp short loc_719170
loc_719160:
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 0Eh
jmp short loc_719170
loc_719169:
mov byte ptr ds:[_ZN5CFont7NewLineE], 1
loc_719170:
pop esi
loc_719171:
cmp byte ptr [edi], 07Eh
je short loc_71917e
loc_719176:
mov al, byte ptr [edi + 1]
inc edi
cmp al, 07Eh
jne short loc_719176
loc_71917e:
cmp byte ptr [edi], 0
lea eax, [edi + 2]
je short loc_719189
lea eax, [edi + 1]
loc_719189:
pop edi
add esp, 020h
ret
mov edi, edi
loc_719190:
dd offset loc_71910f
dd offset loc_719118
dd offset loc_719145
dd offset loc_718f83
dd offset loc_719160
dd offset loc_71912a
dd offset loc_718f68
dd offset loc_718fb9
dd offset loc_71914e
dd offset loc_719133
dd offset loc_71913c
dd offset loc_719169
dd offset loc_7190fd
dd offset loc_719085
dd offset loc_7190eb
dd offset loc_718f28
dd offset loc_7190c9
dd offset loc_7190f4
dd offset loc_719121
dd offset loc_719157
dd offset loc_718f9e
dd offset loc_719106
dd offset loc_719063
dd offset loc_7190a7
dd offset loc_719170
loc_7191f4:
db 00h,018h,01h,018h,018h,02h,03h,04h,05h,018h,018h,06h,07h,018h,08h,09h
db 018h,0Ah,0Bh,0Ch,0Dh,0Eh,0Fh,010h,011h,012h,013h,014h,015h,016h,018h,018h
db 018h,018h,018h,018h,018h,02h,03h,04h,05h,018h,018h,06h,07h,018h,08h,09h
db 017h,0Ah,0Bh,0Ch,0Dh,0Eh,0Fh,010h,011h,012h,013h,014h,015h,016h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
