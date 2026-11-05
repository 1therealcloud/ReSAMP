.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN6CWorld7PlayersE:byte
extern unk_8ccb80:byte
extern unk_b7cf28:byte
public sub_513220
public loc_513244
public loc_513247
public loc_51327b
public loc_51328d
public loc_513290
.text segment byte public use32 'CODE'
sub_513220:
sub esp, 030h
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
mov byte ptr ds:[unk_8ccb80], 5
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_513244
add eax, 030h
jmp short loc_513247
loc_513244:
lea eax, [ecx + 4]
loc_513247:
push 0
push 1
push 1
push 0
push 0
push 0
push 0
push 1
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
push eax
lea eax, [esp + 060h]
push eax
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
je short loc_51327b
xor al, al
add esp, 030h
ret 0Ch
loc_51327b:
mov ecx, dword ptr ds:[unk_b7cf28]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_51328d
add eax, 030h
jmp short loc_513290
loc_51328d:
lea eax, [ecx + 4]
loc_513290:
push 0
push 1
push 1
push 0
push 0
push 0
push 0
push 1
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
push eax
lea eax, [esp + 060h]
push eax
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
neg al
sbb al, al
inc al
add esp, 030h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
