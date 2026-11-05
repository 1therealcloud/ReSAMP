.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision27BuildCacheOfCameraCollisionEP10CColSphereS1_:near
extern fOne:byte
extern sub_4181b0:near
extern unk_858b8c:byte
extern unk_8a5b10:byte
extern unk_9655c8:byte
extern unk_9655cc:byte
extern unk_9655d8:byte
extern unk_b6ec6c:byte
public sub_41b000
public loc_41b0c0
public loc_41b134
public loc_41b13c
public loc_41b172
.text segment byte public use32 'CODE'
sub_41b000:
sub esp, 0CC8h
push esi
mov esi, dword ptr [esp + 0CD0h]
push edi
mov edi, dword ptr [esp + 0CD8h]
lea eax, [esp + 050h]
lea ecx, [esp + 0690h]
push edi
push esi
mov dword ptr ds:[unk_9655cc], eax
mov dword ptr ds:[unk_9655c8], ecx
call near ptr _ZN10CCollision27BuildCacheOfCameraCollisionEP10CColSphereS1_
add esp, 8
test al, al
mov byte ptr [esp + 0Bh], al
je near ptr loc_41b172
fld dword ptr [edi]
mov edx, dword ptr [esp + 0CE0h]
fsub dword ptr [esi]
mov eax, dword ptr ds:[unk_8a5b10]
mov ecx, dword ptr [esi + 0Ch]
push ebx
mov ebx, dword ptr ds:[unk_9655d8]
fstp dword ptr [esp + 028h]
fld dword ptr [edi + 4]
mov dword ptr [esp + 014h], edx
fsub dword ptr [esi + 4]
mov edx, dword ptr [esi]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 4]
fstp dword ptr [esp + 02Ch]
fld dword ptr [edi + 8]
mov edi, dword ptr ds:[unk_9655c8]
fsub dword ptr [esi + 8]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esi + 8]
push ebp
mov ebp, dword ptr ds:[unk_9655cc]
fstp dword ptr [esp + 034h]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 020h], 03F800000h
fsub dword ptr [esp + 0CE8h]
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], ecx
jmp short loc_41b0c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_41b0c0:
fmul dword ptr ds:[unk_858b8c]
push edi
lea edx, [esp + 020h]
push edx
fadd dword ptr [esp + 020h]
push ebp
push ebx
lea eax, [esp + 048h]
fst dword ptr [esp + 024h]
push eax
fmul dword ptr [esp + 038h]
lea ecx, [esp + 058h]
push ecx
mov dword ptr [esp + 034h], 0
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 058h]
call near ptr sub_4181b0
add esp, 018h
test al, al
je short loc_41b134
mov edx, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 01Ch]
mov eax, edi
mov edi, ebp
mov ebp, eax
mov dword ptr [esp + 020h], edx
jmp short loc_41b13c
loc_41b134:
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], eax
loc_41b13c:
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
je near ptr loc_41b0c0
mov ecx, dword ptr [esp + 0CE4h]
fstp st(0)
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 050h]
mov al, byte ptr [esp + 013h]
fstp dword ptr [ecx]
pop ebp
mov dword ptr ds:[unk_b6ec6c], edx
pop ebx
loc_41b172:
pop edi
pop esi
add esp, 0CC8h
ret
db 090h,090h,090h,090h,090h
.text ends
end
