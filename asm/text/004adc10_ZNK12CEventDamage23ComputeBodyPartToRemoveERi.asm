.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern random:near
public _ZNK12CEventDamage23ComputeBodyPartToRemoveERi
public loc_4adc38
public loc_4adc50
public loc_4adc71
public loc_4adc7e
public loc_4adc8b
public loc_4adc98
public loc_4adca5
public loc_4adcb2
public loc_4adcf3
public loc_4adcfc
public loc_4add0c
public loc_4add40
.text segment byte public use32 'CODE'
_ZNK12CEventDamage23ComputeBodyPartToRemoveERi:
sub esp, 014h
push esi
mov esi, dword ptr [esp + 01Ch]
mov dword ptr [esi], 0
mov eax, dword ptr [ecx + 01Ch]
cmp eax, 033h
db 0Fh,087h,0C9h,00h,00h,00h ; ja 0x4adcf3
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4add0c]
dd offset loc_4add0c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4adcfc]
dd offset loc_4adcfc
loc_4adc38:
mov al, byte ptr [ecx + 041h]
test al, al
db 0Fh,084h,0B0h,00h,00h,00h ; je 0x4adcf3
mov dword ptr [esi], 2
pop esi
add esp, 014h
ret 4
loc_4adc50:
mov al, byte ptr [ecx + 041h]
test al, al
db 0Fh,084h,098h,00h,00h,00h ; je 0x4adcf3
mov ecx, dword ptr [ecx + 020h]
lea eax, [ecx - 5]
cmp eax, 4
db 0Fh,087h,089h,00h,00h,00h ; ja 0x4adcf3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4add40]
dd offset loc_4add40
loc_4adc71:
mov dword ptr [esi], 2
pop esi
add esp, 014h
ret 4
loc_4adc7e:
mov dword ptr [esi], 3
pop esi
add esp, 014h
ret 4
loc_4adc8b:
mov dword ptr [esi], 4
pop esi
add esp, 014h
ret 4
loc_4adc98:
mov dword ptr [esi], 7
pop esi
add esp, 014h
ret 4
loc_4adca5:
mov dword ptr [esi], 8
pop esi
add esp, 014h
ret 4
loc_4adcb2:
mov al, byte ptr [ecx + 041h]
test al, al
je short loc_4adcf3
push 5
push 0
mov dword ptr [esp + 0Ch], 3
mov dword ptr [esp + 010h], 8
mov dword ptr [esp + 014h], 2
mov dword ptr [esp + 018h], 4
mov dword ptr [esp + 01Ch], 7
call near ptr random
mov ecx, dword ptr [esp + eax*4 + 0Ch]
add esp, 8
mov dword ptr [esi], ecx
loc_4adcf3:
pop esi
add esp, 014h
ret 4
mov edi, edi
loc_4adcfc:
dd offset loc_4adc38
dd offset loc_4adcb2
dd offset loc_4adc50
dd offset loc_4adcf3
loc_4add0c:
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 01h,03h,03h,03h,03h,03h,03h,03h,02h,02h,02h,02h,03h,03h,02h,02h
db 03h,02h,02h,01h,01h,03h,02h,03h,03h,03h,03h,03h,03h,03h,00h,03h
db 03h,03h,03h,01h
loc_4add40:
dd offset loc_4adc7e
dd offset loc_4adc8b
dd offset loc_4adc98
dd offset loc_4adca5
dd offset loc_4adc71
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
