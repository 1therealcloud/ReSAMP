.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText4LoadEh:near
extern _ZN5CText6UnloadEh:near
extern __imp__GetKeyboardLayout@4:byte
extern __imp__GetSystemDefaultLCID@0:byte
extern __imp__GetUserDefaultLCID@0:byte
extern unk_ba67c4:byte
extern unk_ba67c8:byte
extern unk_ba67cc:byte
public _Z18InitialiseLanguagev
public loc_746601
public loc_74660a
public loc_746613
public loc_74661c
public loc_74662b
public loc_74664b
public loc_746657
public loc_746663
public loc_74666f
public loc_74667b
public loc_746685
public loc_7466b0
public loc_7466c4
.text segment byte public use32 'CODE'
_Z18InitialiseLanguagev:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[__imp__GetSystemDefaultLCID@0]
call edi
mov ebx, eax
and ebx, 03FFh
call dword ptr ds:[__imp__GetUserDefaultLCID@0]
mov esi, eax
push 0
and esi, 03FFh
call dword ptr ds:[__imp__GetKeyboardLayout@4]
mov ebp, eax
and ebp, 03FFh
call edi
call dword ptr ds:[__imp__GetUserDefaultLCID@0]
movzx edi, ax
push 0
shr edi, 0Ah
call dword ptr ds:[__imp__GetKeyboardLayout@4]
cmp esi, 7
jne short loc_746601
mov eax, esi
jmp short loc_74662b
loc_746601:
cmp esi, 0Ch
jne short loc_74660a
mov eax, esi
jmp short loc_74662b
loc_74660a:
cmp esi, 0Ah
jne short loc_746613
mov eax, esi
jmp short loc_74662b
loc_746613:
cmp esi, 010h
jne short loc_74661c
mov eax, esi
jmp short loc_74662b
loc_74661c:
xor eax, eax
cmp edi, 3
setne al
dec eax
and eax, 0FFFFFF94h
add eax, 9
loc_74662b:
pop edi
pop esi
lea ecx, [ebp - 7]
cmp ecx, 9
pop ebp
mov dword ptr ds:[unk_ba67c4], ebx
pop ebx
db 077h,03Eh ; ja 0x74667b
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x7466c4]
dd offset loc_7466c4
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7466b0]
dd offset loc_7466b0
loc_74664b:
mov dword ptr ds:[unk_ba67c8], 1
jmp short loc_746685
loc_746657:
mov dword ptr ds:[unk_ba67c8], 2
jmp short loc_746685
loc_746663:
mov dword ptr ds:[unk_ba67c8], 3
jmp short loc_746685
loc_74666f:
mov dword ptr ds:[unk_ba67c8], 4
jmp short loc_746685
loc_74667b:
mov dword ptr ds:[unk_ba67c8], 0
loc_746685:
cmp eax, 0Ah
setne dl
dec dl
push 0
mov ecx, offset TheText
and edx, 4
mov byte ptr ds:[unk_ba67cc], dl
call near ptr _ZN5CText6UnloadEh
push 0
mov ecx, offset TheText
call near ptr _ZN5CText4LoadEh
ret
nop
loc_7466b0:
dd offset loc_746657
dd offset loc_74666f
dd offset loc_74664b
dd offset loc_746663
dd offset loc_74667b
loc_7466c4:
db 00h,04h,04h,01h,04h,02h,04h,04h,04h,03h,090h,090h
.text ends
end
