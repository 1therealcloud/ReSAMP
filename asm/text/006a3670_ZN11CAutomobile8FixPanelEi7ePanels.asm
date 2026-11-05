.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager14SetPanelStatusEij:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6a3670:near
public _ZN11CAutomobile8FixPanelEi7ePanels
public loc_6a36b0
public loc_6a36bc
public loc_6a3727
.text segment byte public use32 'CODE'
_ZN11CAutomobile8FixPanelEi7ePanels:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6a3670
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
push edi
mov esi, ecx
push 0
push eax
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetPanelStatusEij
mov edi, dword ptr [esp + 060h]
lea eax, [esi + 06ACh]
mov ecx, 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a36b0:
movsx edx, word ptr [eax]
cmp edx, edi
jne short loc_6a36bc
mov word ptr [eax], 0FFFFh
loc_6a36bc:
add eax, 020h
dec ecx
jne short loc_6a36b0
mov eax, dword ptr [esi + edi*4 + 0648h]
test eax, eax
je short loc_6a3727
push 1
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
mov eax, dword ptr [esi + edi*4 + 0648h]
push 0
add eax, 010h
push eax
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 038h]
push ecx
push edx
push eax
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0
call near ptr _ZN7CMatrix12SetTranslateEfff
lea ecx, [esp + 8]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 8]
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6a3727:
mov ecx, dword ptr [esp + 050h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
