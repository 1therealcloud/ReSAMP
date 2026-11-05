.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
public ?setCopVehicleSpeedForPersuit
public loc_41cb89
public loc_41cb95
public loc_41cba1
public loc_41cbad
public loc_41cbb9
public loc_41cbc5
public loc_41cbd1
public loc_41cbdc
public loc_41cbe0
.text segment byte public use32 'CODE'
?setCopVehicleSpeedForPersuit:
push -1
call near ptr _Z16FindPlayerWantedi
mov eax, dword ptr [eax + 02Ch]
add esp, 4
cmp eax, 6
db 077h,05Ah ; ja 0x41cbdc
db 0FFh,024h,085h,0E0h,0CBh,041h,00h ; jmp dword ptr [eax*4 + 0x41cbe0]
loc_41cb89:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax + 03D0h], 8
ret
loc_41cb95:
mov ecx, dword ptr [esp + 4]
mov byte ptr [ecx + 03D0h], 0Ah
ret
loc_41cba1:
mov edx, dword ptr [esp + 4]
mov byte ptr [edx + 03D0h], 0Fh
ret
loc_41cbad:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax + 03D0h], 014h
ret
loc_41cbb9:
mov ecx, dword ptr [esp + 4]
mov byte ptr [ecx + 03D0h], 019h
ret
loc_41cbc5:
mov edx, dword ptr [esp + 4]
mov byte ptr [edx + 03D0h], 01Eh
ret
loc_41cbd1:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax + 03D0h], 028h
loc_41cbdc:
ret
db 08Dh,049h,00h
loc_41cbe0:
dd offset loc_41cb89
db 095h,0CBh,041h,00h,0A1h,0CBh,041h,00h,0ADh,0CBh,041h,00h,0B9h,0CBh,041h,00h
db 0C5h,0CBh,041h,00h,0D1h,0CBh,041h,00h,090h,090h,090h,090h
.text ends
end
