.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels
public loc_6c26b3
public loc_6c26b9
public loc_6c26bf
public loc_6c26c5
public loc_6c26cb
public loc_6c26d0
public loc_6c26d4
.text segment byte public use32 'CODE'
_ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels:
mov ecx, dword ptr [esp + 4]
or eax, 0FFFFFFFFh
cmp ecx, 6
db 077h,024h ; ja 0x6c26d0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6c26d4]
dd offset loc_6c26d4
loc_6c26b3:
mov eax, 0Fh
ret
loc_6c26b9:
mov eax, 0Eh
ret
loc_6c26bf:
mov eax, 012h
ret
loc_6c26c5:
mov eax, 0Ch
ret
loc_6c26cb:
mov eax, 0Dh
loc_6c26d0:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c26d4:
dd offset loc_6c26b3
dd offset loc_6c26b9
dd offset loc_6c26d0
dd offset loc_6c26d0
dd offset loc_6c26bf
dd offset loc_6c26c5
dd offset loc_6c26cb
.text ends
end
