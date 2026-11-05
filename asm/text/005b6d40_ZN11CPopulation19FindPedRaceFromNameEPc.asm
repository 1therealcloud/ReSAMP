.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CPopulation19FindPedRaceFromNameEPc
public loc_5b6d46
public loc_5b6d53
public loc_5b6d6c
public loc_5b6d75
public loc_5b6d7b
public loc_5b6d81
public loc_5b6d87
public loc_5b6d90
public loc_5b6da4
.text segment byte public use32 'CODE'
_ZN11CPopulation19FindPedRaceFromNameEPc:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
loc_5b6d46:
mov al, byte ptr [ecx + edx*1]
cmp al, 061h
jb short loc_5b6d53
cmp al, 07Ah
ja short loc_5b6d53
add al, 0E0h
loc_5b6d53:
movzx eax, al
add eax, -042h
cmp eax, 015h
db 077h,0Eh ; ja 0x5b6d6c
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x5b6da4]
dd offset loc_5b6da4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5b6d90]
dd offset loc_5b6d90
loc_5b6d6c:
inc ecx
cmp ecx, 2
db 07Ch,0D4h ; jl 0x5b6d46
xor eax, eax
ret
loc_5b6d75:
mov eax, 1
ret
loc_5b6d7b:
mov eax, 2
ret
loc_5b6d81:
mov eax, 3
ret
loc_5b6d87:
mov eax, 4
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b6d90:
dd offset loc_5b6d75
dd offset loc_5b6d87
dd offset loc_5b6d81
dd offset loc_5b6d7b
dd offset loc_5b6d6c
loc_5b6da4:
db 00h,04h,04h,04h,04h,04h,01h,02h,04h,04h,04h,04h,04h,02h,04h,04h
db 04h,04h,04h,04h,04h,03h,090h,090h,090h,090h,090h,090h
.text ends
end
