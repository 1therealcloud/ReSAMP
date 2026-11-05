.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64f070
public loc_64f0a8
public loc_64f0af
public loc_64f0b6
public loc_64f0d0
public loc_64f0d7
public loc_64f0dd
public loc_64f0e0
public loc_64f0f0
public loc_64f0fc
.text segment byte public use32 'CODE'
sub_64f070:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 0590h]
xor eax, eax
cmp edx, 9
db 074h,035h ; je 0x64f0b6
mov edx, dword ptr [ecx + 0384h]
mov edx, dword ptr [edx + 0CCh]
shr edx, 9
test dl, 1
db 075h,021h ; jne 0x64f0b6
mov edx, dword ptr [esp + 8]
add edx, -8
cmp edx, 3
db 077h,03Ch ; ja 0x64f0dd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x64f0e0]
dd offset loc_64f0e0
loc_64f0a8:
mov eax, dword ptr [ecx + 0468h]
ret
loc_64f0af:
mov eax, dword ptr [ecx + 046Ch]
ret
loc_64f0b6:
mov edx, dword ptr [esp + 8]
add edx, -8
cmp edx, 0Ah
db 077h,01Bh ; ja 0x64f0dd
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x64f0fc]
dd offset loc_64f0fc
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x64f0f0]
dd offset loc_64f0f0
loc_64f0d0:
mov eax, dword ptr [ecx + 0460h]
ret
loc_64f0d7:
mov eax, dword ptr [ecx + 0464h]
loc_64f0dd:
ret
mov edi, edi
loc_64f0e0:
dd offset loc_64f0d7
dd offset loc_64f0af
dd offset loc_64f0d0
dd offset loc_64f0a8
loc_64f0f0:
dd offset loc_64f0d0
dd offset loc_64f0d7
dd offset loc_64f0dd
loc_64f0fc:
db 00h,01h,00h,01h,02h,02h,02h,02h,02h,02h,00h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
