.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d4DrawEffffRK5CRGBA:near
extern unk_859520:byte
extern unk_8652b4:byte
extern unk_8652b8:byte
extern unk_8652bc:byte
extern unk_8652c0:byte
extern unk_8652c4:byte
extern unk_8652c8:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager15PrintRadioIconsEv
public loc_574711
public loc_574735
public loc_574745
public loc_57475b
public loc_57476b
public loc_57477d
public loc_57478d
public loc_57479e
public loc_5747b2
public loc_5747e8
public loc_574829
public loc_574839
public loc_574851
public loc_574861
public loc_574873
public loc_574883
public loc_5748a2
public loc_5748b6
public loc_5748f8
.text segment byte public use32 'CODE'
_ZN12CMenuManager15PrintRadioIconsEv:
sub esp, 018h
push ebx
push ebp
push esi
mov ebp, ecx
push edi
mov edi, 1
mov dword ptr [esp + 010h], 02Ch
lea esi, [ebp + 0FCh]
mov ebx, 0Ch
loc_574711:
movsx eax, byte ptr [ebp + 052h]
cmp eax, edi
je near ptr loc_5747e8
mov ecx, dword ptr ds:[unk_c17048]
cmp ecx, 01C0h
jne short loc_574735
mov dword ptr [esp + 014h], 0420C0000h
jmp short loc_574745
loc_574735:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652c8]
fstp dword ptr [esp + 014h]
loc_574745:
mov eax, dword ptr ds:[unk_c17044]
cmp eax, 0280h
jne short loc_57475b
mov dword ptr [esp + 018h], 0420C0000h
jmp short loc_57476b
loc_57475b:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652c4]
fstp dword ptr [esp + 018h]
loc_57476b:
cmp ecx, 01C0h
jne short loc_57477d
mov dword ptr [esp + 01Ch], 043960000h
jmp short loc_57478d
loc_57477d:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652c0]
fstp dword ptr [esp + 01Ch]
loc_57478d:
cmp eax, 0280h
fild dword ptr [esp + 010h]
jne short loc_57479e
fstp dword ptr [esp + 020h]
jmp short loc_5747b2
loc_57479e:
fild dword ptr ds:[unk_c17044]
fmul st(0), st(1)
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp + 020h]
fstp st(0)
loc_5747b2:
push 01Eh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
push eax
push ecx
mov ecx, esi
call near ptr _ZN9CSprite2d4DrawEffffRK5CRGBA
loc_5747e8:
mov ecx, dword ptr [esp + 010h]
add ecx, 02Fh
inc edi
add esi, 4
dec ebx
mov dword ptr [esp + 010h], ecx
jne near ptr loc_574711
mov al, byte ptr [ebp + 052h]
test al, al
jle near ptr loc_5748f8
cmp al, 0Dh
jge near ptr loc_5748f8
mov edx, dword ptr ds:[unk_c17048]
cmp edx, 01C0h
jne short loc_574829
mov dword ptr [esp + 020h], 042700000h
jmp short loc_574839
loc_574829:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652bc]
fstp dword ptr [esp + 020h]
loc_574839:
mov ecx, dword ptr ds:[unk_c17044]
cmp ecx, 0280h
jne short loc_574851
mov dword ptr [esp + 01Ch], 042700000h
jmp short loc_574861
loc_574851:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652b8]
fstp dword ptr [esp + 01Ch]
loc_574861:
cmp edx, 01C0h
jne short loc_574873
mov dword ptr [esp + 018h], 043910000h
jmp short loc_574883
loc_574873:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652b4]
fstp dword ptr [esp + 018h]
loc_574883:
movsx edx, al
imul edx, edx, 02Fh
sub edx, 0Fh
cmp ecx, 0280h
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
jne short loc_5748a2
fstp dword ptr [esp + 014h]
jmp short loc_5748b6
loc_5748a2:
fild dword ptr ds:[unk_c17044]
fmul st(0), st(1)
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp + 014h]
fstp st(0)
loc_5748b6:
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 01Ch]
push ecx
movsx ecx, byte ptr [ebp + 052h]
push edx
push eax
lea ecx, [ebp + ecx*4 + 0F8h]
call near ptr _ZN9CSprite2d4DrawEffffRK5CRGBA
loc_5748f8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
.text ends
end
