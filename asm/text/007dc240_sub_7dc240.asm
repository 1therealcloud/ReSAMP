.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aChrm:byte
extern aInvalidChrmFixedRedP:byte
extern aInvalidFixedChrmBlue:byte
extern aInvalidFixedChrmGree:byte
extern aInvalidFixedChrmWhit:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
public sub_7dc240
public loc_7dc48f
public loc_7dc4a5
public loc_7dc4bb
public loc_7dc4d1
.text segment byte public use32 'CODE'
sub_7dc240:
mov ecx, dword ptr [esp + 8]
sub esp, 020h
cmp ecx, 013880h
jg near ptr loc_7dc4d1
mov eax, dword ptr [esp + 02Ch]
cmp eax, 013880h
jg near ptr loc_7dc4d1
lea edx, [ecx + eax*1]
cmp edx, 0186A0h
jg near ptr loc_7dc4d1
mov edx, ecx
mov byte ptr [esp + 3], cl
shr edx, 018h
db 088h,054h,024h,00h ; mov byte ptr [esp], dl
mov edx, ecx
shr edx, 010h
mov byte ptr [esp + 1], dl
mov edx, ecx
mov ecx, eax
mov byte ptr [esp + 7], al
shr edx, 8
shr ecx, 018h
mov byte ptr [esp + 2], dl
mov byte ptr [esp + 4], cl
mov edx, eax
mov ecx, eax
mov eax, dword ptr [esp + 030h]
shr edx, 010h
shr ecx, 8
cmp eax, 013880h
mov byte ptr [esp + 5], dl
mov byte ptr [esp + 6], cl
jg near ptr loc_7dc4bb
mov ecx, dword ptr [esp + 034h]
cmp ecx, 013880h
jg near ptr loc_7dc4bb
lea edx, [eax + ecx*1]
cmp edx, 0186A0h
jg near ptr loc_7dc4bb
mov edx, eax
mov byte ptr [esp + 0Bh], al
shr edx, 018h
mov byte ptr [esp + 8], dl
mov edx, eax
shr edx, 010h
mov byte ptr [esp + 9], dl
mov edx, eax
mov eax, ecx
mov byte ptr [esp + 0Fh], cl
shr eax, 018h
mov byte ptr [esp + 0Ch], al
mov eax, ecx
shr edx, 8
shr eax, 8
mov byte ptr [esp + 0Ah], dl
mov edx, ecx
mov byte ptr [esp + 0Eh], al
mov eax, dword ptr [esp + 038h]
shr edx, 010h
cmp eax, 013880h
mov byte ptr [esp + 0Dh], dl
jg near ptr loc_7dc4a5
mov ecx, dword ptr [esp + 03Ch]
cmp ecx, 013880h
jg near ptr loc_7dc4a5
lea edx, [eax + ecx*1]
cmp edx, 0186A0h
jg near ptr loc_7dc4a5
mov edx, eax
mov byte ptr [esp + 013h], al
shr edx, 018h
mov byte ptr [esp + 010h], dl
mov edx, eax
shr edx, 010h
mov byte ptr [esp + 011h], dl
mov edx, eax
mov eax, ecx
mov byte ptr [esp + 017h], cl
shr eax, 018h
mov byte ptr [esp + 014h], al
mov eax, ecx
shr edx, 8
shr eax, 8
mov byte ptr [esp + 012h], dl
mov edx, ecx
mov byte ptr [esp + 016h], al
mov eax, dword ptr [esp + 040h]
shr edx, 010h
cmp eax, 013880h
mov byte ptr [esp + 015h], dl
jg near ptr loc_7dc48f
mov ecx, dword ptr [esp + 044h]
cmp ecx, 013880h
jg near ptr loc_7dc48f
lea edx, [eax + ecx*1]
cmp edx, 0186A0h
jg near ptr loc_7dc48f
mov edx, eax
mov byte ptr [esp + 01Bh], al
shr edx, 018h
mov byte ptr [esp + 018h], dl
mov edx, eax
shr edx, 010h
mov byte ptr [esp + 019h], dl
mov edx, eax
mov eax, ecx
mov byte ptr [esp + 01Fh], cl
shr eax, 018h
shr edx, 8
mov byte ptr [esp + 01Ch], al
mov eax, ecx
mov byte ptr [esp + 01Ah], dl
mov edx, ecx
shr eax, 8
push esi
mov esi, dword ptr [esp + 028h]
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 022h], al
push 4
xor al, al
shr edx, 010h
push ecx
push esi
mov byte ptr [esp + 02Dh], dl
mov byte ptr [esp + 038h], al
mov byte ptr [esp + 039h], al
mov byte ptr [esp + 03Ah], al
mov byte ptr [esp + 03Bh], 020h
call near ptr sub_7d2be0
push 4
push offset aChrm
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aChrm
push esi
call near ptr sub_7d2e30
lea edx, [esp + 02Ch]
push 020h
push edx
push esi
call near ptr sub_7d2e30
lea eax, [esp + 038h]
push 020h
push eax
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 028h], cl
mov byte ptr [esp + 029h], dl
mov ecx, eax
lea edx, [esp + 028h]
push 4
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 036h], cl
mov byte ptr [esp + 037h], al
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
add esp, 020h
ret
loc_7dc48f:
mov eax, dword ptr [esp + 024h]
push offset aInvalidFixedChrmBlue
push eax
call near ptr sub_7d3510
add esp, 8
add esp, 020h
ret
loc_7dc4a5:
mov ecx, dword ptr [esp + 024h]
push offset aInvalidFixedChrmGree
push ecx
call near ptr sub_7d3510
add esp, 8
add esp, 020h
ret
loc_7dc4bb:
mov edx, dword ptr [esp + 024h]
push offset aInvalidChrmFixedRedP
push edx
call near ptr sub_7d3510
add esp, 8
add esp, 020h
ret
loc_7dc4d1:
mov eax, dword ptr [esp + 024h]
push offset aInvalidFixedChrmWhit
push eax
call near ptr sub_7d3510
add esp, 8
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
