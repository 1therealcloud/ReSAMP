.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN14CBouncingPanel8SetPanelEssf:near
extern _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
extern _rand:near
extern unk_858c7c:byte
extern unk_858cc4:byte
extern unk_858ee4:byte
public _ZN11CAutomobile15SetBumperDamageE7ePanelsb
public loc_6b13d0
public loc_6b13f4
public loc_6b1430
public loc_6b1446
public loc_6b145d
public loc_6b146e
.text segment byte public use32 'CODE'
_ZN11CAutomobile15SetBumperDamageE7ePanelsb:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
push edi
mov bl, al
call near ptr _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels
mov ebp, eax
mov eax, dword ptr [esi + ebp*4 + 0648h]
add esp, 4
test eax, eax
je near ptr loc_6b146e
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edx + 05Ch]
mov ecx, ebp
mov edi, 1
shl edi, cl
test dword ptr [edx + 0310h], edi
je near ptr loc_6b146e
cmp bl, 2
jne near ptr loc_6b1430
mov eax, dword ptr [esi + 0384h]
test dword ptr [eax + 0CCh], 010000000h
jne near ptr loc_6b146e
xor edi, edi
lea ecx, [esi + 06ACh]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6b13d0:
mov ax, word ptr [ecx]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6b13f4
movsx edx, ax
cmp edx, ebp
je near ptr loc_6b146e
inc edi
add ecx, 020h
cmp edi, 3
jle short loc_6b13d0
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_6b13f4:
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
push ecx
shl edi, 5
lea ecx, [edi + esi*1 + 06ACh]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ee4]
fsub dword ptr ds:[unk_858cc4]
fstp dword ptr [esp]
push 0
push ebp
call near ptr _ZN14CBouncingPanel8SetPanelEssf
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_6b1430:
cmp bl, 1
jne short loc_6b1446
push 2
mov ecx, esi
push eax
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_6b1446:
cmp bl, 3
jne short loc_6b146e
mov al, byte ptr [esp + 018h]
test al, al
jne short loc_6b145d
push 0
push ebp
mov ecx, esi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
loc_6b145d:
mov eax, dword ptr [esi + ebp*4 + 0648h]
push 0
mov ecx, esi
push eax
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
loc_6b146e:
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
