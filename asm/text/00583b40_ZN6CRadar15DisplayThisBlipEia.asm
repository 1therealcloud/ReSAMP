.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN5CGame8currAreaE:byte
extern unk_ba678d:byte
extern unk_ba678e:byte
extern unk_ba6790:byte
public _ZN6CRadar15DisplayThisBlipEia
public loc_583b71
public loc_583b74
public loc_583b85
public loc_583b89
public loc_583b8c
public loc_583b9d
public loc_583ba4
public loc_583bb5
public loc_583bbc
public loc_583bd4
public loc_583be4
public loc_583c24
public loc_583c2c
.text segment byte public use32 'CODE'
_ZN6CRadar15DisplayThisBlipEia:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
db 075h,073h ; jne 0x583bbc
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
db 075h,062h ; jne 0x583bbc
mov eax, dword ptr [esp + 4]
cmp eax, 03Fh
db 077h,041h ; ja 0x583ba4
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x583be4]
dd offset loc_583be4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x583bd4]
dd offset loc_583bd4
loc_583b71:
mov al, 1
ret
loc_583b74:
mov al, byte ptr ds:[unk_ba678d]
test al, al
mov al, byte ptr [esp + 8]
je short loc_583b85
test al, al
jl short loc_583b71
loc_583b85:
cmp al, 1
je short loc_583b71
loc_583b89:
xor al, al
ret
loc_583b8c:
mov al, byte ptr ds:[unk_ba678e]
test al, al
mov al, byte ptr [esp + 8]
je short loc_583b9d
test al, al
jl short loc_583b71
loc_583b9d:
cmp al, 3
jne short loc_583b89
mov al, 1
ret
loc_583ba4:
mov al, byte ptr ds:[unk_ba6790]
test al, al
mov al, byte ptr [esp + 8]
je short loc_583bb5
test al, al
jl short loc_583b71
loc_583bb5:
cmp al, 2
jne short loc_583b89
mov al, 1
ret
loc_583bbc:
mov eax, dword ptr [esp + 4]
cmp eax, 034h
ja short loc_583b89
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x583c2c]
dd offset loc_583c2c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x583c24]
dd offset loc_583c24
nop
loc_583bd4:
dd offset loc_583b71
dd offset loc_583b74
dd offset loc_583b8c
dd offset loc_583ba4
loc_583be4:
db 00h,00h,00h,00h,00h,01h,01h,01h,02h,01h,01h,01h,02h,02h,01h,02h
db 02h,01h,02h,03h,03h,02h,01h,02h,02h,02h,02h,01h,02h,01h,01h,03h
db 03h,01h,02h,01h,01h,02h,02h,01h,02h,03h,02h,02h,02h,01h,02h,02h
db 01h,01h,01h,01h,01h,01h,01h,01h,03h,03h,02h,02h,02h,02h,02h,01h
loc_583c24:
dd offset loc_583b71
dd offset loc_583b89
loc_583c2c:
db 00h,00h,00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,00h,01h,01h,01h,01h,00h,01h,01h,00h,01h,01h,01h
db 01h,01h,01h,01h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
