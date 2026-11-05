.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c13GetTileCentreEffP5RwV3d:near
extern sub_5922c0:near
extern unk_858b8c:byte
extern unk_8d22b0:byte
public _ZN10Interior_c14GetBoundingBoxEP17FurnitureEntity_cP7CVector
public loc_593ddd
.text segment byte public use32 'CODE'
_ZN10Interior_c14GetBoundingBoxEP17FurnitureEntity_cP7CVector:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 0E24h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov al, byte ptr [eax]
test al, al
push edi
je short loc_593ddd
cmp al, 1
je short loc_593ddd
cmp al, 6
je short loc_593ddd
xor al, al
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 8
loc_593ddd:
mov eax, dword ptr [ebp + 8]
movzx edx, word ptr [eax + 0Ch]
movzx ebx, word ptr [eax + 0Eh]
xor eax, eax
mov ecx, 0384h
lea edi, [esp + 020h]
rep stosd
mov ecx, edx
imul ecx, ecx, 01Eh
add ecx, ebx
mov dword ptr [esp + ecx*4 + 020h], 1
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 018h]
push ecx
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 024h]
push ecx
lea eax, [esp + 02Ch]
push eax
push ebx
push edx
mov ecx, esi
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 030h], ebx
call near ptr sub_5922c0
mov ecx, dword ptr ds:[unk_8d22b0]
fild dword ptr [esp + 014h]
mov edi, dword ptr [ebp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
push edi
fadd dword ptr [esp + 010h]
sub esp, 8
mov ecx, esi
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 028h]
fsub dword ptr ds:[unk_858b8c]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
fild dword ptr [esp + 010h]
lea edx, [edi + 0Ch]
push edx
sub esp, 8
fsub dword ptr ds:[unk_858b8c]
mov ecx, esi
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 028h]
fsub dword ptr ds:[unk_858b8c]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
fild dword ptr [esp + 010h]
lea eax, [edi + 018h]
push eax
sub esp, 8
fsub dword ptr ds:[unk_858b8c]
mov ecx, esi
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 024h]
fadd dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
fild dword ptr [esp + 014h]
add edi, 024h
push edi
sub esp, 8
fadd dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 024h]
fadd dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
mov ecx, esi
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
pop edi
pop esi
mov al, 1
pop ebx
mov esp, ebp
pop ebp
ret 8
db 090h
.text ends
end
