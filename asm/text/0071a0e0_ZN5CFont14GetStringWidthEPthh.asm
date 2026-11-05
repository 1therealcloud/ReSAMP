.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont16GetCharacterSizeEt:near
extern _ZN9CMessages18GetGxtStringLengthEPt:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern sub_719750:near
public _ZN5CFont14GetStringWidthEPthh
public loc_71a112
public loc_71a121
public loc_71a133
public loc_71a150
public loc_71a165
public loc_71a181
public loc_71a190
public loc_71a198
public loc_71a1a2
public loc_71a1a9
public loc_71a1b9
public loc_71a1df
public loc_71a1f7
.text segment byte public use32 'CODE'
_ZN5CFont14GetStringWidthEPthh:
sub esp, 0198h
push ebx
push esi
mov esi, dword ptr [esp + 01A4h]
push esi
mov dword ptr [esp + 010h], 0
mov byte ptr [esp + 0Fh], 0
xor bl, bl
call near ptr _ZN9CMessages18GetGxtStringLengthEPt
movzx edx, ax
lea ecx, [esp + 014h]
add esp, 4
xor eax, eax
sub esi, ecx
loc_71a112:
cmp edx, 018Fh
mov ecx, 018Fh
jg short loc_71a121
mov ecx, edx
loc_71a121:
cmp eax, ecx
jge short loc_71a133
lea ecx, [esi + eax*1]
mov cl, byte ptr [esp + ecx*1 + 010h]
mov byte ptr [esp + eax*1 + 010h], cl
inc eax
jmp short loc_71a112
loc_71a133:
lea edx, [esp + 010h]
push edx
mov byte ptr [esp + eax*1 + 014h], 0
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
add esp, 4
lea esi, [esp + 010h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_71a150:
mov al, byte ptr [esi]
cmp al, 020h
mov cl, byte ptr [esp + 01A8h]
jne short loc_71a165
test cl, cl
je near ptr loc_71a1f7
loc_71a165:
test al, al
je near ptr loc_71a1f7
cmp al, 07Eh
jne short loc_71a1a9
test cl, cl
jne short loc_71a181
mov al, byte ptr [esp + 0Bh]
test al, al
jne short loc_71a1f7
test bl, bl
jne short loc_71a1f7
loc_71a181:
mov al, byte ptr [esi + 1]
inc esi
cmp al, 07Eh
je short loc_71a198
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_71a190:
mov al, byte ptr [esi + 1]
inc esi
cmp al, 07Eh
jne short loc_71a190
loc_71a198:
inc esi
test bl, bl
jne short loc_71a1a2
cmp byte ptr [esi], 07Eh
jne short loc_71a150
loc_71a1a2:
mov byte ptr [esp + 0Bh], 1
jmp short loc_71a150
loc_71a1a9:
test cl, cl
jne short loc_71a1b9
cmp al, 020h
jne short loc_71a1b9
mov cl, byte ptr [esp + 0Bh]
test cl, cl
jne short loc_71a1f7
loc_71a1b9:
mov cl, byte ptr [esp + 01ACh]
sub al, 020h
test cl, cl
push eax
jne short loc_71a1df
call near ptr sub_719750
fadd dword ptr [esp + 010h]
add esp, 4
inc esi
fstp dword ptr [esp + 0Ch]
mov bl, 1
jmp near ptr loc_71a150
loc_71a1df:
call near ptr _ZN5CFont16GetCharacterSizeEt
fadd dword ptr [esp + 010h]
add esp, 4
inc esi
fstp dword ptr [esp + 0Ch]
mov bl, 1
jmp near ptr loc_71a150
loc_71a1f7:
fld dword ptr [esp + 0Ch]
pop esi
pop ebx
add esp, 0198h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
