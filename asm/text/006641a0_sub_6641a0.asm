.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_858b8c:byte
public sub_6641a0
public loc_664212
public loc_664232
public loc_664252
public loc_664272
public loc_664285
public loc_664294
.text segment byte public use32 'CODE'
sub_6641a0:
sub esp, 018h
mov eax, dword ptr [ecx + 010h]
xor edx, edx
mov dword ptr [ecx + 02Ch], edx
mov dword ptr [ecx + 028h], edx
mov dword ptr [ecx + 024h], edx
movsx eax, word ptr [eax + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
push esi
mov esi, eax
push edi
mov edi, dword ptr [esi]
mov dword ptr [esp + 8], edi
mov edi, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
add eax, 0Ch
mov dword ptr [esp + 010h], esi
mov esi, dword ptr [eax]
mov dword ptr [esp + 014h], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [ecx + 014h]
cmp eax, edx
mov dword ptr [esp + 0Ch], edi
pop edi
mov dword ptr [esp + 014h], esi
pop esi
jne short loc_664212
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr [ecx + 020h]
fstp dword ptr [ecx + 024h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + 028h]
add esp, 018h
ret
loc_664212:
cmp eax, 1
jne short loc_664232
fld dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 020h]
fstp dword ptr [ecx + 024h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + 028h]
add esp, 018h
ret
loc_664232:
cmp eax, 2
jne short loc_664252
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr [ecx + 020h]
fstp dword ptr [ecx + 024h]
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + 028h]
add esp, 018h
ret
loc_664252:
cmp eax, 3
jne short loc_664272
fld dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 020h]
fstp dword ptr [ecx + 024h]
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx + 028h]
add esp, 018h
ret
loc_664272:
cmp eax, 4
jne short loc_664285
fld dword ptr [esp + 4]
fsub dword ptr [ecx + 020h]
fstp dword ptr [ecx + 028h]
add esp, 018h
ret
loc_664285:
cmp eax, 5
jne short loc_664294
fld dword ptr [esp + 010h]
fadd dword ptr [ecx + 020h]
fstp dword ptr [ecx + 028h]
loc_664294:
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
