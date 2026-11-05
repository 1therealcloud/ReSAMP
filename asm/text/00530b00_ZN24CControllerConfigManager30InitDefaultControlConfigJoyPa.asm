.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType:near
extern unk_c9214c:byte
extern unk_c92150:byte
public _ZN24CControllerConfigManager30InitDefaultControlConfigJoyPadEj
public loc_530b14
public loc_530b45
public loc_530b52
public loc_530b6c
public loc_530b79
public loc_530b93
public loc_530bad
public loc_530bc7
public loc_530bd4
public loc_530bee
public loc_530c15
public loc_530c2f
public loc_530c49
public loc_530c70
public loc_530c97
public loc_530cb1
public loc_530cc2
public loc_530cd3
public loc_530ce0
public loc_530cfa
public loc_530d07
public loc_530d21
public loc_530d3b
public loc_530d55
public loc_530d62
public loc_530d7c
public loc_530da3
public loc_530dbd
public loc_530dd7
public loc_530de4
public loc_530e0b
public loc_530e32
public loc_530e4c
public loc_530e50
public loc_530e90
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager30InitDefaultControlConfigJoyPadEj:
mov eax, dword ptr [esp + 4]
cmp eax, 010h
push esi
mov esi, ecx
mov byte ptr [esi], 1
jbe short loc_530b14
mov eax, 010h
loc_530b14:
cmp dword ptr ds:[unk_c9214c], 03427h
db 0Fh,085h,09Eh,01h,00h,00h ; jne 0x530cc2
cmp dword ptr ds:[unk_c92150], 01190h
db 0Fh,085h,08Eh,01h,00h,00h ; jne 0x530cc2
dec eax
cmp eax, 0Fh
db 0Fh,087h,0Eh,03h,00h,00h ; ja 0x530e4c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x530e50]
dd offset loc_530e50
loc_530b45:
push 3
push 010h
push 030h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530b52:
push 3
push 0Fh
push 032h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Fh
push 01Bh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530b6c:
push 3
push 0Eh
push 02Fh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530b79:
push 3
push 0Dh
push 031h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Dh
push 01Ah
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530b93:
push 3
push 0Bh
push 0Eh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Bh
push 01Eh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530bad:
push 3
push 0Ah
push 01Dh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Ah
push 0Fh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530bc7:
push 3
push 9
push 0Bh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530bd4:
push 3
push 8
push 01Fh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 8
push 02Dh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530bee:
push 3
push 7
push 010h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 7
push 1
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 7
push 013h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530c15:
push 3
push 6
push 2
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 6
push 023h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530c2f:
push 3
push 5
push 3
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 5
push 022h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530c49:
push 3
push 4
push 019h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 4
push 0Ch
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 4
push 8
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530c70:
push 3
push 3
push 018h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 3
push 0Dh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 3
push 9
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530c97:
push 3
push 2
push 0
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 2
push 012h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530cb1:
push 3
push 1
push 0Ah
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
pop esi
ret 4
loc_530cc2:
dec eax
cmp eax, 0Fh
db 0Fh,087h,080h,01h,00h,00h ; ja 0x530e4c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x530e90]
dd offset loc_530e90
loc_530cd3:
push 3
push 010h
push 030h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530ce0:
push 3
push 0Fh
push 032h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Fh
push 01Bh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530cfa:
push 3
push 0Eh
push 02Fh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530d07:
push 3
push 0Dh
push 031h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Dh
push 01Ah
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530d21:
push 3
push 0Bh
push 0Eh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Bh
push 01Eh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530d3b:
push 3
push 0Ah
push 01Dh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 0Ah
push 0Fh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530d55:
push 3
push 9
push 0Bh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530d62:
push 3
push 8
push 01Fh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 8
push 02Dh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530d7c:
push 3
push 7
push 010h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 7
push 1
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 7
push 013h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530da3:
push 3
push 6
push 2
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 6
push 023h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530dbd:
push 3
push 5
push 3
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 5
push 022h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530dd7:
push 3
push 4
push 0Ah
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530de4:
push 3
push 3
push 019h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 3
push 0Ch
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 3
push 8
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530e0b:
push 3
push 2
push 018h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 2
push 0Dh
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 2
push 9
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530e32:
push 3
push 1
push 0
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
push 3
push 1
push 012h
mov ecx, esi
call near ptr _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
loc_530e4c:
pop esi
ret 4
loc_530e50:
dd offset loc_530cb1
dd offset loc_530c97
dd offset loc_530c70
dd offset loc_530c49
dd offset loc_530c2f
dd offset loc_530c15
dd offset loc_530bee
dd offset loc_530bd4
dd offset loc_530bc7
dd offset loc_530bad
dd offset loc_530b93
dd offset loc_530b93
dd offset loc_530b79
dd offset loc_530b6c
dd offset loc_530b52
dd offset loc_530b45
loc_530e90:
dd offset loc_530e32
dd offset loc_530e0b
dd offset loc_530de4
dd offset loc_530dd7
dd offset loc_530dbd
dd offset loc_530da3
dd offset loc_530d7c
dd offset loc_530d62
dd offset loc_530d55
dd offset loc_530d3b
dd offset loc_530d21
dd offset loc_530d21
dd offset loc_530d07
dd offset loc_530cfa
dd offset loc_530ce0
dd offset loc_530cd3
.text ends
end
