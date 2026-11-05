.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern unk_86fec0:byte
extern unk_96f854:byte
public sub_669ff0
public loc_66a021
public loc_66a068
public loc_66a070
public loc_66a096
public loc_66a0d9
public loc_66a0df
public loc_66a0f3
.text segment byte public use32 'CODE'
sub_669ff0:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, ecx
mov ax, word ptr [esi + 01Ch]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push edi
je short loc_66a068
movzx ecx, ax
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je short loc_66a068
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_66a021
lea edi, [ebx + 4]
loc_66a021:
movzx ecx, word ptr [esi + 01Eh]
imul ecx, ecx, 01Ch
movzx eax, ax
lea edx, [esp + 0Ch]
push edx
add ecx, dword ptr [eax*4 + unk_96f854]
call near ptr CPathNode__GetCoors
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
fstp st(0)
jmp short loc_66a070
loc_66a068:
mov dword ptr [esp + 01Ch], 0497423F0h
loc_66a070:
mov cx, word ptr [esi + 018h]
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_66a0d9
movzx edx, cx
mov eax, dword ptr [edx*4 + unk_96f854]
test eax, eax
je short loc_66a0d9
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_66a096
lea edi, [ebx + 4]
loc_66a096:
movzx edx, cx
movzx ecx, word ptr [esi + 01Ah]
imul ecx, ecx, 01Ch
lea eax, [esp + 0Ch]
push eax
add ecx, dword ptr [edx*4 + unk_96f854]
call near ptr CPathNode__GetCoors
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
jmp short loc_66a0df
loc_66a0d9:
fld dword ptr ds:[unk_86fec0]
loc_66a0df:
fcom dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebx
fnstsw ax
test ah, 5
jnp short loc_66a0f3
fstp st(0)
fld dword ptr [esp + 010h]
loc_66a0f3:
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
