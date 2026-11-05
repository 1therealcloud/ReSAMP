.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN14CDamageManager14SetPanelStatusEij:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
public _ZN11CAutomobile8PopPanelEi7ePanelsb
public loc_6adfb6
public loc_6adfb8
public loc_6adfc0
public loc_6adfdc
.text segment byte public use32 'CODE'
_ZN11CAutomobile8PopPanelEi7ePanelsb:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, ecx
lea ebx, [esi + 05A0h]
push ebp
mov ecx, ebx
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
cmp al, 3
je short loc_6adfdc
mov al, byte ptr [esp + 018h]
test al, al
push edi
mov edi, dword ptr [esp + 014h]
je short loc_6adfc0
cmp edi, 5
jl short loc_6adfb6
cmp edi, 6
jg short loc_6adfb6
push 0
jmp short loc_6adfb8
loc_6adfb6:
push 5
loc_6adfb8:
mov ecx, esi
push edi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
loc_6adfc0:
push 3
push ebp
mov ecx, ebx
call near ptr _ZN14CDamageManager14SetPanelStatusEij
mov eax, dword ptr [esi + edi*4 + 0648h]
push 0
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
pop edi
loc_6adfdc:
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
