.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern __chkstk:near
extern sub_598430:near
extern sub_598690:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_598d80
public loc_598da9
public loc_598dae
public loc_598df0
public loc_598e25
public loc_598e4b
public loc_598e50
public loc_598e90
public loc_598ea4
public loc_598eb6
public loc_598edd
public loc_598ef6
public loc_598f14
public loc_598f21
public loc_598f39
.text segment byte public use32 'CODE'
sub_598d80:
mov eax, 0201Ch
call near ptr __chkstk
mov eax, dword ptr ds:[unk_b6f03c]
push ebx
xor ebx, ebx
cmp eax, ebx
push esi
push edi
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 014h], 0FFFFFFFFh
je short loc_598da9
add eax, 030h
jmp short loc_598dae
loc_598da9:
mov eax, offset unk_b6f02c
loc_598dae:
push ebx
push ebx
push ebx
push ebx
push 1
lea ecx, [esp + 03Ch]
push ecx
push 0800h
lea edx, [esp + 030h]
push edx
push ebx
push 042C80000h
push eax
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp word ptr [esp + 014h], bx
mov dword ptr [esp + 01Ch], ebx
jle near ptr loc_598f14
push ebp
lea ebp, [esp + 02Ch]
mov dword ptr [esp + 01Ch], ebp
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_598df0:
mov eax, dword ptr [ebp]
movsx ecx, word ptr [eax + 022h]
mov edx, dword ptr [eax + 018h]
test edx, edx
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 028h], ecx
je near ptr loc_598ef6
mov al, byte ptr [eax + 02Fh]
mov esi, dword ptr ds:[_ZN5CGame8currAreaE]
movzx edx, al
cmp edx, esi
je short loc_598e25
cmp al, 0Dh
jne near ptr loc_598ef6
loc_598e25:
mov al, byte ptr [ecx + 0Dh]
test al, al
mov dword ptr [esp + 014h], 0
jbe near ptr loc_598ef6
mov edx, dword ptr [esp + 02030h]
lea eax, [ebx + ebx*4]
shl eax, 4
lea esi, [eax + edx*1 + 028h]
jmp short loc_598e50
loc_598e4b:
mov ecx, dword ptr [esp + 028h]
nop
loc_598e50:
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
mov edi, eax
cmp byte ptr [edi + 0Ch], 5
jne short loc_598edd
mov ecx, dword ptr [ebp]
push ecx
mov ecx, dword ptr [esp + 028h]
push edi
call near ptr sub_598690
test al, al
je short loc_598edd
test ebx, ebx
mov byte ptr [esp + 013h], 0
jle short loc_598eb6
mov ebp, dword ptr [ebp]
mov eax, dword ptr [esp + 02030h]
mov ecx, ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_598e90:
cmp dword ptr [eax], ebp
jne short loc_598ea4
mov edx, dword ptr [eax + 8]
mov dl, byte ptr [edx + 011h]
cmp dl, byte ptr [edi + 011h]
jne short loc_598ea4
mov byte ptr [esp + 013h], 1
loc_598ea4:
add eax, 050h
dec ecx
jne short loc_598e90
mov al, byte ptr [esp + 013h]
test al, al
mov ebp, dword ptr [esp + 01Ch]
jne short loc_598edd
loc_598eb6:
cmp ebx, dword ptr [esp + 02034h]
jge short loc_598edd
mov eax, dword ptr [ebp]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi - 028h], eax
mov dword ptr [esi - 020h], edi
mov dword ptr [esi], ecx
mov dword ptr [esi - 024h], 1
mov byte ptr [esi + 024h], 0
inc ebx
add esi, 050h
loc_598edd:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 014h]
movzx ecx, byte ptr [edx + 0Dh]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_598e4b
loc_598ef6:
mov eax, dword ptr [esp + 020h]
movsx edx, word ptr [esp + 018h]
inc eax
add ebp, 4
cmp eax, edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], ebp
jl near ptr loc_598df0
pop ebp
loc_598f14:
test ebx, ebx
jle short loc_598f39
mov esi, dword ptr [esp + 0202Ch]
mov edi, ebx
loc_598f21:
mov eax, dword ptr [esp + 02030h]
mov ecx, dword ptr [esp + 020h]
push eax
push esi
call near ptr sub_598430
add esi, 050h
dec edi
jne short loc_598f21
loc_598f39:
pop edi
pop esi
mov eax, ebx
pop ebx
add esp, 0201Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
