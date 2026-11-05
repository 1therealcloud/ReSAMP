.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__CurrentWorldZone:byte
extern CPopulation__m_TranslationArray:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_8e4bb8:byte
extern unk_8e4c00:byte
extern unk_8e4c04:byte
extern unk_8e4c08:byte
extern unk_8e4c0c:byte
extern unk_8e4c10:byte
extern unk_8e4c14:byte
extern unk_8e4c18:byte
extern unk_8e4c1c:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0bc78:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public sub_60ffd0
public loc_60ffe0
public loc_610040
public loc_61004c
public loc_610070
public loc_6100a9
public loc_6100b3
public loc_6100bd
public loc_6100c7
public loc_6100d1
public loc_6100db
public loc_6100e5
public loc_6100ef
public loc_610119
public loc_610132
.text segment byte public use32 'CODE'
sub_60ffd0:
sub esp, 8
push ebx
push ebp
push esi
mov dword ptr [esp + 010h], 0
push edi
nop
loc_60ffe0:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov edx, dword ptr ds:[unk_c0bc70]
mov ecx, dword ptr ds:[unk_c0bc74]
lea ecx, [edx + ecx*2]
mov edx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx edx, byte ptr [edx + 0Fh]
lea ecx, [ecx + ecx*4]
and edx, 01Fh
lea ecx, [edx + ecx*4]
lea ecx, [ecx + ecx*8]
movzx edx, byte ptr [ecx*2 + unk_c0bc78]
lea ecx, [ecx*2 + unk_c0bc78]
xor esi, esi
cmp eax, edx
jl short loc_61004c
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_610040:
sub eax, edx
movzx edx, byte ptr [ecx + 1]
inc esi
inc ecx
cmp eax, edx
jge short loc_610040
loc_61004c:
mov eax, dword ptr ds:[CPopulation__CurrentWorldZone]
lea ecx, [eax + esi*2]
mov edx, esi
add edx, ecx
mov edi, dword ptr [edx*4 + CPopulation__m_TranslationArray]
movsx ebp, word ptr [edi*2 + unk_c0ecc0]
mov dword ptr [esp + 010h], 0
nop
loc_610070:
cmp dword ptr [esp + 010h], ebp
jge near ptr loc_610132
mov eax, dword ptr [esi*4 + unk_8e4bb8]
inc eax
cdq
idiv ebp
mov ecx, dword ptr ds:[unk_8e4c00]
mov eax, edi
imul eax, eax, 015h
add eax, edx
movzx eax, word ptr [eax*2 + unk_c0f358]
cmp ecx, eax
mov dword ptr [esi*4 + unk_8e4bb8], edx
mov dl, 1
jne short loc_6100a9
xor dl, dl
loc_6100a9:
cmp dword ptr ds:[unk_8e4c04], eax
jne short loc_6100b3
xor dl, dl
loc_6100b3:
cmp dword ptr ds:[unk_8e4c08], eax
jne short loc_6100bd
xor dl, dl
loc_6100bd:
cmp dword ptr ds:[unk_8e4c0c], eax
jne short loc_6100c7
xor dl, dl
loc_6100c7:
cmp dword ptr ds:[unk_8e4c10], eax
jne short loc_6100d1
xor dl, dl
loc_6100d1:
cmp dword ptr ds:[unk_8e4c14], eax
jne short loc_6100db
xor dl, dl
loc_6100db:
cmp dword ptr ds:[unk_8e4c18], eax
jne short loc_6100e5
xor dl, dl
loc_6100e5:
cmp dword ptr ds:[unk_8e4c1c], eax
jne short loc_6100ef
xor dl, dl
loc_6100ef:
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx ecx, byte ptr [ecx + 03Ah]
test ecx, ecx
je short loc_610119
dec ecx
mov ebx, 1
shl ebx, cl
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx ecx, byte ptr [ecx + 010h]
and ecx, 0Fh
db 084h,0D9h ; test cl, bl
jne short loc_610119
xor dl, dl
loc_610119:
mov ebx, dword ptr [esp + 010h]
inc ebx
test dl, dl
mov dword ptr [esp + 010h], ebx
je near ptr loc_610070
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_610132:
mov eax, dword ptr [esp + 014h]
inc eax
cmp eax, 0Ah
mov dword ptr [esp + 014h], eax
jl near ptr loc_60ffe0
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
add esp, 8
ret
db 090h
.text ends
end
