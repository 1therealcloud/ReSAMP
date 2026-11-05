.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_415320:near
extern unk_8a5b17:byte
extern unk_965590:byte
extern unk_965594:byte
extern unk_965598:byte
extern unk_96559c:byte
public sub_4154a0
public loc_4154b2
public loc_4154ec
public loc_4154f2
public loc_41550c
public loc_41551d
public loc_415524
.text segment byte public use32 'CODE'
sub_4154a0:
mov al, byte ptr ds:[unk_8a5b17]
sub esp, 010h
test al, al
jne short loc_4154b2
xor al, al
add esp, 010h
ret
loc_4154b2:
mov eax, dword ptr ds:[unk_965594]
push esi
mov esi, dword ptr ds:[unk_96559c]
push edi
mov edi, dword ptr ds:[unk_965598]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[unk_965590]
cmp edi, eax
mov byte ptr [esp + 0Bh], 0
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], eax
jg short loc_415524
push ebx
mov ebx, dword ptr [esp + 024h]
push ebp
mov ebp, dword ptr [esp + 02Ch]
lea esp, [esp]
loc_4154ec:
cmp esi, dword ptr [esp + 014h]
jg short loc_41551d
loc_4154f2:
mov ecx, dword ptr [esp + 024h]
push ebp
push ebx
push ecx
push edi
push esi
call near ptr sub_415320
add esp, 014h
test al, al
je short loc_41550c
mov byte ptr [esp + 013h], 1
loc_41550c:
mov eax, dword ptr [esp + 014h]
inc esi
cmp esi, eax
jle short loc_4154f2
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
loc_41551d:
inc edi
cmp edi, eax
jle short loc_4154ec
pop ebp
pop ebx
loc_415524:
mov al, byte ptr [esp + 0Bh]
pop edi
pop esi
add esp, 010h
ret
db 0FFh,0EBh,011h,05h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h
.text ends
end
