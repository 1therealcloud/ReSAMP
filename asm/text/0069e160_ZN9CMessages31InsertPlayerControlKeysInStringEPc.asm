.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _ZN24CControllerConfigManager25GetGxtStringOfCommandKeysEtPtt:near
extern _ZN9CMessages16GxtStringCompareEPcS0_t:near
extern unk_b703bc:byte
public _ZN9CMessages31InsertPlayerControlKeysInStringEPc
public loc_69e186
public loc_69e193
public loc_69e1b0
public loc_69e1e0
public loc_69e206
public loc_69e276
public loc_69e290
public loc_69e2b3
public loc_69e2ba
public loc_69e2c7
public loc_69e2d8
public loc_69e2e3
public loc_69e300
public loc_69e309
public loc_69e32f
public loc_69e34e
public loc_69e351
.text segment byte public use32 'CODE'
_ZN9CMessages31InsertPlayerControlKeysInStringEPc:
mov edx, dword ptr [esp + 4]
sub esp, 0330h
push ebp
xor ebp, ebp
cmp edx, ebp
je near ptr loc_69e351
mov cl, byte ptr [edx]
push ebx
push esi
xor esi, esi
test cl, cl
push edi
mov dword ptr [esp + 018h], esi
mov eax, edx
je short loc_69e193
loc_69e186:
mov cl, byte ptr [eax + 1]
inc esi
inc eax
test cl, cl
jne short loc_69e186
mov dword ptr [esp + 018h], esi
loc_69e193:
xor eax, eax
cmp si, bp
mov ecx, 064h
lea edi, [esp + 01B0h]
rep stosd
mov dword ptr [esp + 014h], ebp
jbe near ptr loc_69e2e3
loc_69e1b0:
movzx eax, bp
mov cl, byte ptr [eax + edx*1]
add eax, edx
cmp cl, 07Eh
jne near ptr loc_69e2c7
cmp byte ptr [eax + 1], 06Bh
jne near ptr loc_69e2c7
cmp byte ptr [eax + 2], cl
jne near ptr loc_69e2c7
add ebp, 4
mov byte ptr [esp + 013h], 0
xor ebx, ebx
mov edi, edi
loc_69e1e0:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_69e2d8
movzx eax, bx
lea eax, [eax + eax*4]
lea ecx, [eax*8 + unk_b703bc]
mov eax, ecx
xor esi, esi
cmp byte ptr [eax], 0
je near ptr loc_69e2ba
loc_69e206:
inc esi
inc eax
cmp byte ptr [eax], 0
jne short loc_69e206
test si, si
jbe near ptr loc_69e2ba
movzx edi, bp
push esi
push ecx
lea ecx, [edi + edx*1]
push ecx
call near ptr _ZN9CMessages16GxtStringCompareEPcS0_t
add esp, 0Ch
test al, al
je near ptr loc_69e2b3
mov eax, dword ptr [esp + 0344h]
movzx edx, si
add edx, edi
cmp byte ptr [edx + eax*1], 07Eh
jne short loc_69e2b3
push 0190h
lea ecx, [esp + 01B4h]
push ecx
push ebx
mov ecx, offset ControlsManager
mov byte ptr [esp + 01Fh], 1
call near ptr _ZN24CControllerConfigManager25GetGxtStringOfCommandKeysEtPtt
mov dl, byte ptr [esp + 01B0h]
xor ecx, ecx
test dl, dl
lea ebp, [esi + ebp*1 + 1]
lea eax, [esp + 01B0h]
je short loc_69e2b3
loc_69e276:
mov dl, byte ptr [eax + 1]
inc ecx
inc eax
test dl, dl
jne short loc_69e276
test cx, cx
jbe short loc_69e2b3
lea eax, [esp + 01B0h]
movzx ecx, cx
mov edi, edi
loc_69e290:
movzx edx, word ptr [esp + 014h]
mov edi, dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], ebx
mov bl, byte ptr [eax]
inc edi
mov byte ptr [eax], 0
inc eax
dec ecx
mov byte ptr [esp + edx*1 + 020h], bl
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], edi
jne short loc_69e290
loc_69e2b3:
mov edx, dword ptr [esp + 0344h]
loc_69e2ba:
inc ebx
cmp bx, 03Bh
jb near ptr loc_69e1e0
jmp short loc_69e2d8
loc_69e2c7:
mov eax, dword ptr [esp + 014h]
movzx esi, ax
inc eax
mov byte ptr [esp + esi*1 + 020h], cl
mov dword ptr [esp + 014h], eax
inc ebp
loc_69e2d8:
cmp bp, word ptr [esp + 018h]
jb near ptr loc_69e1b0
loc_69e2e3:
movzx eax, word ptr [esp + 014h]
mov byte ptr [esp + eax*1 + 020h], 0
mov bl, byte ptr [esp + 020h]
xor ecx, ecx
test bl, bl
lea eax, [esp + 020h]
je short loc_69e309
jmp short loc_69e300
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69e300:
mov bl, byte ptr [eax + 1]
inc ecx
inc eax
test bl, bl
jne short loc_69e300
loc_69e309:
xor eax, eax
test cx, cx
jbe short loc_69e32f
movzx eax, cx
mov ecx, eax
mov ebx, ecx
shr ecx, 2
lea esi, [esp + 020h]
mov edi, edx
rep movsd
mov ecx, ebx
and ecx, 3
cmp ax, 0190h
rep movsb
jae short loc_69e34e
loc_69e32f:
mov ecx, 0190h
sub ecx, eax
movzx ecx, cx
movzx edi, ax
add edi, edx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
loc_69e34e:
pop edi
pop esi
pop ebx
loc_69e351:
pop ebp
add esp, 0330h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
