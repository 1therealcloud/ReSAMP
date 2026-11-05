.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed:near
extern sub_5f7a00:near
extern sub_5fa130:near
extern sub_5fb590:near
extern sub_5fb670:near
public sub_5fc070
public loc_5fc0ae
public loc_5fc0c5
public loc_5fc0dc
public loc_5fc0f3
public loc_5fc108
public loc_5fc11b
public loc_5fc120
public loc_5fc138
.text segment byte public use32 'CODE'
sub_5fc070:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 018h]
xor eax, eax
test ecx, ecx
db 0Fh,084h,099h,00h,00h,00h ; je 0x5fc11b
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
db 0Fh,085h,08Ah,00h,00h,00h ; jne 0x5fc11b
movsx edx, word ptr [esi + 0Eh]
add edx, 0FFFFFA22h
cmp edx, 0Eh
db 077h,07Bh ; ja 0x5fc11b
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x5fc138]
dd offset loc_5fc138
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x5fc120]
dd offset loc_5fc120
loc_5fc0ae:
mov eax, dword ptr [esp + 010h]
push 1
push eax
push ecx
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr sub_5fb590
add esp, 010h
pop esi
ret
loc_5fc0c5:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push 1
push edx
push ecx
push eax
call near ptr sub_5fb670
add esp, 010h
pop esi
ret
loc_5fc0dc:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push 1
push edx
push ecx
push eax
call near ptr sub_5fa130
add esp, 010h
pop esi
ret
loc_5fc0f3:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
push esi
call near ptr _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed
add esp, 0Ch
pop esi
ret
loc_5fc108:
mov eax, dword ptr [esp + 010h]
push eax
push ecx
mov ecx, dword ptr [esp + 014h]
push ecx
call near ptr sub_5f7a00
add esp, 0Ch
loc_5fc11b:
pop esi
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5fc120:
dd offset loc_5fc0ae
dd offset loc_5fc0c5
dd offset loc_5fc0dc
dd offset loc_5fc0f3
dd offset loc_5fc108
dd offset loc_5fc11b
loc_5fc138:
db 00h,01h,05h,02h,05h,05h,05h,05h,03h,05h,05h,05h,05h,05h,04h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
