.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
extern sub_5fffd0:near
public sub_6034b0
public loc_6034cb
public loc_6034d0
public loc_603500
public loc_603505
public loc_603520
public loc_603538
public loc_603548
public loc_603551
public loc_603560
.text segment byte public use32 'CODE'
sub_6034b0:
push ecx
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax]
push ebx
xor bl, bl
test eax, eax
mov dword ptr [esp + 4], ecx
je near ptr loc_603560
push ebp
push esi
push edi
jmp short loc_6034d0
loc_6034cb:
mov eax, dword ptr [esp + 018h]
nop
loc_6034d0:
mov esi, dword ptr [eax]
mov dl, byte ptr [esi + 036h]
mov ecx, dword ptr [eax + 4]
and dl, 7
cmp dl, 4
mov dword ptr [esp + 018h], ecx
jne short loc_603505
mov ecx, dword ptr [esi + 0140h]
mov eax, dword ptr [esi + 01Ch]
mov ebx, ecx
shr ebx, 018h
and bl, 1
db 084h,0C2h ; test dl, al
jne short loc_603500
test eax, 040000h
je short loc_603551
loc_603500:
test cl, 040h
jne short loc_603551
loc_603505:
movsx eax, word ptr [esi + 022h]
mov ebp, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov al, byte ptr [ebp + 0Dh]
xor edi, edi
test al, al
jbe short loc_603551
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_603520:
push edi
mov ecx, ebp
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
cmp byte ptr [eax + 0Ch], 3
jne short loc_603548
test byte ptr [eax + 037h], 1
je short loc_603538
test bl, bl
je short loc_603548
loc_603538:
mov ecx, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 014h]
push esi
push eax
call near ptr sub_5fffd0
loc_603548:
movzx edx, byte ptr [ebp + 0Dh]
inc edi
cmp edi, edx
jl short loc_603520
loc_603551:
mov eax, dword ptr [esp + 018h]
test eax, eax
jne near ptr loc_6034cb
pop edi
pop esi
pop ebp
loc_603560:
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
