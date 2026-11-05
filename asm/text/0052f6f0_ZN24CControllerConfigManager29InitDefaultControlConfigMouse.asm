.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni:near
public _ZN24CControllerConfigManager29InitDefaultControlConfigMouseERK21CMouseControllerStateb
public loc_52f718
public loc_52f735
public loc_52f752
public loc_52f760
public loc_52f7a2
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager29InitDefaultControlConfigMouseERK21CMouseControllerStateb:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
cmp byte ptr [edi], 0
mov esi, ecx
je short loc_52f718
push 1
push 0
mov byte ptr [esi + 012E0h], 1
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 1
push 012h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
loc_52f718:
mov al, byte ptr [edi + 1]
test al, al
je short loc_52f735
push 3
push 02Dh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 3
push 025h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
loc_52f735:
mov al, byte ptr [edi + 2]
test al, al
je short loc_52f752
push 2
push 024h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 2
push 0Eh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
loc_52f752:
mov al, byte ptr [edi + 3]
test al, al
jne short loc_52f760
mov al, byte ptr [edi + 4]
test al, al
je short loc_52f7a2
loc_52f760:
push 4
push 3
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 5
push 2
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 4
push 01Ah
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 5
push 01Bh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 4
push 8
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
push 5
push 9
mov ecx, esi
call near ptr _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
loc_52f7a2:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
