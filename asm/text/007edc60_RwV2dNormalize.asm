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
public _RwV2dNormalize
public loc_7edcc8
public loc_7edd0a
public loc_7edd52
.text segment byte public use32 'CODE'
_RwV2dNormalize:
sub esp, 8
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr ds:[unk_c97934]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fst dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_7edcc8
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + edx*1]
add edi, 0800h
mov dword ptr [esp + 018h], edi
mov edi, dword ptr [esp + 018h]
shr edi, 0Ch
and edi, 0FFFh
mov eax, dword ptr [eax + edi*4]
mov edi, dword ptr [esp + 018h]
shr edi, 1
and edi, 03FC00000h
add eax, edi
pop edi
mov dword ptr [esp + 014h], eax
loc_7edcc8:
fstp dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7edd0a
mov eax, dword ptr [esi + edx*1 + 4]
mov edx, dword ptr [esp + 4]
add edx, 0800h
mov dword ptr [esp + 4], edx
mov edx, dword ptr [esp + 4]
shr edx, 0Ch
and edx, 0FFFh
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [esp + 4]
not edx
shr edx, 1
and edx, 03FC00000h
add eax, edx
mov dword ptr [esp + 4], eax
loc_7edd0a:
fld dword ptr [esp + 4]
fmul dword ptr [ecx]
mov eax, dword ptr [esp + 010h]
pop esi
fstp dword ptr [eax]
fld dword ptr [ecx + 4]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_7edd52
push 019h
mov dword ptr [esp + 4], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 8], eax
lea eax, [esp + 4]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7edd52:
fld dword ptr [esp + 010h]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
