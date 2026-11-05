.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fZero:byte
public sub_6d5400
public loc_6d541d
public loc_6d5427
public loc_6d542d
public loc_6d5444
public loc_6d548a
.text segment byte public use32 'CODE'
sub_6d5400:
mov eax, dword ptr [ecx + 0594h]
sub esp, 0Ch
cmp eax, 0Bh
je short loc_6d5427
cmp eax, 6
jne short loc_6d541d
mov al, byte ptr [ecx + 05C0h]
test al, al
jne short loc_6d5427
loc_6d541d:
mov al, byte ptr [ecx + 042Ch]
test al, al
jns short loc_6d542d
loc_6d5427:
xor al, al
add esp, 0Ch
ret
loc_6d542d:
movsx eax, word ptr [ecx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [eax + 03Ch], 5
mov eax, dword ptr [eax + 05Ch]
je short loc_6d5444
add eax, 030h
loc_6d5444:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
mov dword ptr [esp + 4], edx
fld dword ptr [esp + 4]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fmul dword ptr [esp + 4]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6d548a
mov eax, 1
add esp, 0Ch
ret
loc_6d548a:
xor eax, eax
add esp, 0Ch
ret
.text ends
end
