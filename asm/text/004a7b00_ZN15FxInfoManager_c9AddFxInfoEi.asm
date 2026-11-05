.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _85A818__ctor:near
extern _85A824__ctor:near
extern _85A830__ctor:near
extern _85A83C__ctor:near
extern _85A848__ctor:near
extern _85A854__ctor:near
extern _85A860__ctor:near
extern _85A86C__ctor:near
extern _85A878__ctor:near
extern _85A884__ctor:near
extern _85A890__ctor:near
extern _85A89C__ctor:near
extern _85A8A8__ctor:near
extern _85A8B4__ctor:near
extern _85A8C0__ctor:near
extern _85A8CC__ctor:near
extern _85A8D8__ctor:near
extern _85A8FC__ctor:near
extern _85A908__ctor:near
extern _85A914__ctor:near
extern _85A920__ctor:near
extern _85A92C__ctor:near
extern _85A938__ctor:near
extern _85A944__ctor:near
extern _85A950__ctor:near
extern _85A95C__ctor:near
extern _ZN13FxInfoEmDir_cC2Ev:near
extern _ZN14FxInfoEmSize_cC2Ev:near
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern _ZN15FxInfoEmAngle_cC2Ev:near
extern _ZN15FxInfoEmSpeed_cC2Ev:near
extern _ZN16FxInfoHeatHaze_cC2Ev:near
extern _ZN18FxInfoSpriteRect_cC2Ev:near
extern _eh_handler_4a7b00:near
extern unk_a9af2c:byte
public _ZN15FxInfoManager_c9AddFxInfoEi
public loc_4a7b68
public loc_4a7ba2
public loc_4a7bdc
public loc_4a7c16
public loc_4a7c50
public loc_4a7c8a
public loc_4a7cdf
public loc_4a7d19
public loc_4a7d53
public loc_4a7d8d
public loc_4a7da9
public loc_4a7de3
public loc_4a7e1d
public loc_4a7e57
public loc_4a7e91
public loc_4a7ecb
public loc_4a7f05
public loc_4a7f3f
public loc_4a7f79
public loc_4a7ff2
public loc_4a802c
public loc_4a8066
public loc_4a80a0
public loc_4a80f3
public loc_4a812d
public loc_4a8167
public loc_4a81a1
public loc_4a8205
public loc_4a823f
public loc_4a8279
public loc_4a82b3
public loc_4a830a
public loc_4a8340
public def_4A7B61
public jpt_4A7B61
public loc_4a83a0
public jpt_4A7DA2
public loc_4a83d0
.text segment byte public use32 'CODE'
_ZN15FxInfoManager_c9AddFxInfoEi:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4a7b00
push eax
mov eax, dword ptr [esp + 010h]
cmp eax, 02080h
mov dword ptr fs:[0], esp
db 0Fh,08Fh,055h,04h,00h,00h ; jg 0x4a7f79
db 0Fh,084h,015h,04h,00h,00h ; je 0x4a7f3f
cmp eax, 01200h
db 0Fh,08Fh,058h,02h,00h,00h ; jg 0x4a7d8d
db 0Fh,084h,018h,02h,00h,00h ; je 0x4a7d53
cmp eax, 01020h
db 0Fh,08Fh,044h,01h,00h,00h ; jg 0x4a7c8a
db 0Fh,084h,04h,01h,00h,00h ; je 0x4a7c50
add eax, 0FFFFEFFFh
cmp eax, 0Fh
db 0Fh,087h,01Ch,08h,00h,00h ; ja 0x4a8376
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4a83a0]
dd offset loc_4a83a0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4a838c]
dd offset jpt_4A7B61
loc_4a7b68:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0
db 0Fh,084h,0ECh,07h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _85A95C__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7ba2:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 1
db 0Fh,084h,0B2h,07h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _ZN14FxInfoEmSize_cC2Ev
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7bdc:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 2
db 0Fh,084h,078h,07h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _ZN15FxInfoEmSpeed_cC2Ev
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7c16:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 3
db 0Fh,084h,03Eh,07h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _ZN13FxInfoEmDir_cC2Ev
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7c50:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 4
db 0Fh,084h,04h,07h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _ZN15FxInfoEmAngle_cC2Ev
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7c8a:
sub eax, 01040h
je near ptr loc_4a7d19
sub eax, 040h
je short loc_4a7cdf
sub eax, 080h
db 0Fh,085h,0D1h,06h,00h,00h ; jne 0x4a8376
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 7
db 0Fh,084h,0AFh,06h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _85A830__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7cdf:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 6
db 0Fh,084h,075h,06h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _85A824__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7d19:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 5
db 0Fh,084h,03Bh,06h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _85A818__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7d53:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 8
db 0Fh,084h,01h,06h,00h,00h ; je 0x4a8376
mov ecx, eax
call near ptr _85A83C__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7d8d:
add eax, 0FFFFDFFFh
cmp eax, 03Fh
db 0Fh,087h,0DBh,05h,00h,00h ; ja 0x4a8376
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4a83d0]
dd offset loc_4a83d0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4a83b0]
dd offset jpt_4A7DA2
loc_4a7da9:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 9
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A848__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7de3:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0Ah
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A854__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7e1d:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0Bh
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A860__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7e57:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0Ch
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A86C__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7e91:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0Dh
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A878__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7ecb:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0Eh
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A884__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7f05:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0Fh
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A890__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7f3f:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 010h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A89C__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7f79:
cmp eax, 04010h
jg near ptr loc_4a81a1
je near ptr loc_4a8167
cmp eax, 04001h
jg near ptr loc_4a80a0
je near ptr loc_4a8066
cmp eax, 02100h
je near ptr loc_4a802c
cmp eax, 02200h
je short loc_4a7ff2
cmp eax, 02400h
jne near ptr def_4A7B61
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 013h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A8C0__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a7ff2:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 012h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A8B4__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a802c:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 011h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A8A8__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a8066:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 014h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A8CC__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a80a0:
sub eax, 04002h
je near ptr loc_4a812d
sub eax, 2
je short loc_4a80f3
sub eax, 4
jne near ptr def_4A7B61
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 017h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _ZN16FxInfoHeatHaze_cC2Ev
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a80f3:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 016h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _ZN18FxInfoSpriteRect_cC2Ev
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a812d:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 015h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A8D8__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a8167:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 018h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A8FC__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a81a1:
cmp eax, 04100h
jg near ptr loc_4a82b3
je near ptr loc_4a8279
sub eax, 04020h
je near ptr loc_4a823f
sub eax, 020h
je short loc_4a8205
sub eax, 040h
jne near ptr def_4A7B61
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 01Bh
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A920__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a8205:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 01Ah
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A914__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a823f:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 019h
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A908__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a8279:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 01Ch
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A92C__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a82b3:
cmp eax, 04200h
je near ptr loc_4a8340
cmp eax, 04400h
je short loc_4a830a
cmp eax, 08001h
jne near ptr def_4A7B61
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 01Fh
je near ptr def_4A7B61
mov ecx, eax
call near ptr _85A950__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a830a:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 01Eh
je short def_4A7B61
mov ecx, eax
call near ptr _85A944__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_4a8340:
push 4
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 01Dh
je short def_4A7B61
mov ecx, eax
call near ptr _85A938__ctor
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
def_4A7B61:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_4A7B61:
dd offset loc_4a7b68
dd offset loc_4a7ba2
dd offset loc_4a7bdc
dd offset loc_4a7c16
dd offset def_4A7B61
loc_4a83a0:
db 00h,04h,04h,01h,04h,04h,04h,02h,04h,04h,04h,04h,04h,04h,04h,03h
jpt_4A7DA2:
dd offset loc_4a7da9
dd offset loc_4a7de3
dd offset loc_4a7e1d
dd offset loc_4a7e57
dd offset loc_4a7e91
dd offset loc_4a7ecb
dd offset loc_4a7f05
dd offset def_4A7B61
loc_4a83d0:
db 00h,01h,07h,02h,07h,07h,07h,03h,07h,07h,07h,07h,07h,07h,07h,04h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,05h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,06h
.text ends
end
