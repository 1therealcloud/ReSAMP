.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__CurrentWorldZone:byte
extern CPopulation__m_TranslationArray:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0bc78:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public sub_610150
public loc_610182
public loc_6101c0
public loc_6101e0
public loc_6101f1
public loc_610202
.text segment byte public use32 'CODE'
sub_610150:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [ecx + 03Ah]
test eax, eax
mov edx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
je short loc_610182
lea ecx, [eax - 1]
mov eax, 1
shl eax, cl
xor ecx, ecx
mov cl, byte ptr [edx + 010h]
and ecx, 0Fh
db 084h,0C1h ; test cl, al
jne short loc_610182
xor al, al
ret
loc_610182:
mov ecx, dword ptr ds:[unk_c0bc70]
mov eax, dword ptr ds:[unk_c0bc74]
lea eax, [ecx + eax*2]
push ebx
xor ecx, ecx
mov cl, byte ptr [edx + 0Fh]
push ebp
push esi
mov esi, dword ptr ds:[CPopulation__CurrentWorldZone]
push edi
xor edi, edi
lea eax, [eax + eax*4]
and ecx, 01Fh
lea eax, [ecx + eax*4]
lea ebx, [eax + eax*8]
lea ebx, [ebx*2 + unk_c0bc78]
lea esi, [esi*4 + CPopulation__m_TranslationArray]
jmp short loc_6101c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6101c0:
cmp byte ptr [ebx], 0
jbe short loc_6101f1
mov eax, dword ptr [esi]
movsx edx, word ptr [eax*2 + unk_c0ecc0]
xor ecx, ecx
test edx, edx
jle short loc_6101f1
imul eax, eax, 02Ah
add eax, offset unk_c0f358
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6101e0:
movzx ebp, word ptr [eax]
cmp dword ptr [esp + 014h], ebp
je short loc_610202
inc ecx
add eax, 2
cmp ecx, edx
jl short loc_6101e0
loc_6101f1:
inc edi
inc ebx
add esi, 0Ch
cmp edi, 012h
jl short loc_6101c0
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_610202:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
