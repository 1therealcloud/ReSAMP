.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock16GetIsTimeInRangeEhh:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern unk_8e4cd0:byte
public sub_40c450
public loc_40c470
public loc_40c4b6
public loc_40c4eb
public loc_40c500
public loc_40c50e
public loc_40c519
.text segment byte public use32 'CODE'
sub_40c450:
mov eax, dword ptr [esp + 4]
push ebp
mov ebp, dword ptr [eax]
test ebp, ebp
je near ptr loc_40c519
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
push edi
jmp short loc_40c470
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_40c470:
mov esi, dword ptr [ebp]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov ebp, dword ptr [ebp + 4]
je near ptr loc_40c50e
mov word ptr [esi + 02Ch], ax
movsx eax, word ptr [esi + 022h]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
je short loc_40c50e
mov ecx, dword ptr [esi + 01Ch]
test ch, 4
jne short loc_40c50e
mov dl, byte ptr [esi + 02Fh]
movzx edi, dl
cmp edi, dword ptr ds:[_ZN5CGame8currAreaE]
je short loc_40c4b6
cmp dl, 0Dh
jne short loc_40c50e
loc_40c4b6:
test ecx, 080000h
jne short loc_40c50e
test cl, cl
jns short loc_40c50e
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 014h]
test eax, eax
je short loc_40c4eb
xor ecx, ecx
mov cl, byte ptr [eax + 1]
xor edx, edx
mov dl, byte ptr [eax]
push ecx
push edx
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
je short loc_40c50e
loc_40c4eb:
mov eax, dword ptr [edi + 01Ch]
test eax, eax
je short loc_40c500
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_40c500
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 01Ch]
loc_40c500:
movsx ecx, word ptr [esi + 022h]
push ebx
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_40c50e:
test ebp, ebp
jne near ptr loc_40c470
pop edi
pop esi
pop ebx
loc_40c519:
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
