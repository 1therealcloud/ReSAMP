.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern fZero:byte
extern unk_c97934:byte
public _RwV3dNormalize
public loc_7eda23
public loc_7eda65
public loc_7edab7
.text segment byte public use32 'CODE'
_RwV3dNormalize:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr ds:[unk_c97934]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld dword ptr [eax + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fst dword ptr [esp + 4]
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_7eda23
push edi
mov edi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + edx*1]
add edi, 0800h
mov dword ptr [esp + 8], edi
mov edi, dword ptr [esp + 8]
shr edi, 0Ch
and edi, 0FFFh
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [esp + 8]
shr edi, 1
and edi, 03FC00000h
add ecx, edi
pop edi
mov dword ptr [esp + 4], ecx
loc_7eda23:
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_7eda65
mov ecx, dword ptr [esi + edx*1 + 4]
mov edx, dword ptr [esp + 018h]
add edx, 0800h
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 018h]
shr edx, 0Ch
and edx, 0FFFh
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [esp + 018h]
not edx
shr edx, 1
and edx, 03FC00000h
add ecx, edx
mov dword ptr [esp + 018h], ecx
loc_7eda65:
fld dword ptr [esp + 018h]
fmul dword ptr [eax]
mov ecx, dword ptr [esp + 014h]
pop esi
fstp dword ptr [ecx]
fld dword ptr [eax + 4]
fmul dword ptr [esp + 014h]
fstp dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fmul dword ptr [esp + 014h]
fstp dword ptr [ecx + 8]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_7edab7
push 019h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7edab7:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
add esp, 0Ch
ret
db 090h
.text ends
end
