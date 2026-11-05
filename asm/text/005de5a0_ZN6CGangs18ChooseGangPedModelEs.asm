.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__CurrentWorldZone:byte
extern GangPedsGrp:byte
extern _ZN6CGangs4GangE:byte
extern _ZN8CCarCtrl12InitSequenceEi:near
extern _ZN8CCarCtrl19FindSequenceElementEi:near
extern unk_8e4cd0:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public _ZN6CGangs18ChooseGangPedModelEs
public loc_5de5f0
public loc_5de637
public loc_5de63e
public loc_5de658
.text segment byte public use32 'CODE'
_ZN6CGangs18ChooseGangPedModelEs:
push ebp
push esi
movsx esi, word ptr [esp + 0Ch]
mov eax, esi
shl eax, 4
cmp byte ptr [eax + _ZN6CGangs4GangE], 0FFh
push edi
jne near ptr loc_5de658
lea ebp, [esi + esi*2]
mov ecx, dword ptr [ebp*4 + GangPedsGrp]
movsx edx, word ptr [ecx*2 + unk_c0ecc0]
push edx
call near ptr _ZN8CCarCtrl12InitSequenceEi
mov eax, dword ptr [ebp*4 + GangPedsGrp]
xor edi, edi
add esp, 4
cmp word ptr [eax*2 + unk_c0ecc0], di
jle short loc_5de637
lea esi, [esi + esi*2]
jmp short loc_5de5f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5de5f0:
push edi
call near ptr _ZN8CCarCtrl19FindSequenceElementEi
mov edx, dword ptr ds:[CPopulation__CurrentWorldZone]
lea ecx, [esi + edx*1]
mov ecx, dword ptr [ecx*4 + GangPedsGrp]
imul ecx, ecx, 015h
add ecx, eax
movzx ecx, word ptr [ecx*2 + unk_c0f358]
lea ecx, [ecx + ecx*4]
add esp, 4
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
je short loc_5de63e
mov edx, dword ptr [ebp*4 + GangPedsGrp]
movsx eax, word ptr [edx*2 + unk_c0ecc0]
inc edi
cmp edi, eax
jl short loc_5de5f0
loc_5de637:
pop edi
pop esi
or eax, 0FFFFFFFFh
pop ebp
ret
loc_5de63e:
add esi, edx
mov ecx, dword ptr [esi*4 + GangPedsGrp]
imul ecx, ecx, 015h
pop edi
add ecx, eax
movzx eax, word ptr [ecx*2 + unk_c0f358]
pop esi
pop ebp
ret
loc_5de658:
mov edx, dword ptr ds:[CPopulation__CurrentWorldZone]
lea eax, [edx + esi*2]
add esi, eax
mov ecx, dword ptr [esi*4 + GangPedsGrp]
imul ecx, ecx, 02Ah
movzx eax, word ptr [ecx + unk_c0f358]
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
