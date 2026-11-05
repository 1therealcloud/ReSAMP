.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern fOne:byte
extern fZero:byte
extern sub_5f7f40:near
extern unk_858b1c:byte
extern unk_858c98:byte
public sub_609de0
public loc_609e2a
public loc_609e3b
public loc_609e4c
public loc_609e62
public loc_609e90
public loc_609e98
public loc_609e9c
public loc_609eb5
public loc_609ec0
public loc_609ec4
.text segment byte public use32 'CODE'
sub_609de0:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
xor eax, eax
mov al, byte ptr [esi + 036h]
mov dword ptr [esp + 4], 03DCCCCCDh
and eax, 7
sub eax, 2
je near ptr loc_609eb5
dec eax
je short loc_609e2a
dec eax
jne near ptr loc_609ec0
mov al, byte ptr [esi + 013Ch]
cmp al, 2
je near ptr loc_609ec0
cmp al, 6
je near ptr loc_609ec0
fld dword ptr ds:[fZero]
pop esi
pop ecx
ret 4
loc_609e2a:
cmp byte ptr [esi + 0484h], 2
jne short loc_609e3b
mov dword ptr [esp + 4], 03E800000h
loc_609e3b:
cmp dword ptr [esi + 0598h], 8
jne short loc_609e4c
mov dword ptr [esp + 4], 03D75C28Fh
loc_609e4c:
push esi
push ecx
call near ptr sub_5f7f40
add esp, 8
test al, al
je short loc_609e62
mov dword ptr [esp + 4], 03D4CCCCDh
loc_609e62:
mov eax, dword ptr [esi + 047Ch]
push 03E8h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_609e90
mov eax, dword ptr [esi + 047Ch]
push 044Dh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_609e98
loc_609e90:
fld dword ptr ds:[unk_858c98]
jmp short loc_609e9c
loc_609e98:
fld dword ptr [esp + 4]
loc_609e9c:
test dword ptr [esi + 0470h], 020000000h
je short loc_609ec4
fstp st(0)
pop esi
fld dword ptr ds:[fOne]
pop ecx
ret 4
loc_609eb5:
fld dword ptr ds:[unk_858b1c]
pop esi
pop ecx
ret 4
loc_609ec0:
fld dword ptr [esp + 4]
loc_609ec4:
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
