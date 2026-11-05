.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZN8CGarages8aGaragesE:byte
extern unk_96ea78:byte
public CGarage__IsPointInAGarageCameraZone
public loc_449bb3
public loc_449bca
public loc_449be5
public loc_449bf8
public loc_449c00
public loc_449c0c
.text segment byte public use32 'CODE'
CGarage__IsPointInAGarageCameraZone:
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, offset _ZN8CGarages8aGaragesE
loc_449bb3:
movzx eax, byte ptr [ecx + 04Ch]
cmp eax, 016h
db 077h,0Eh ; ja 0x449bca
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x449c0c]
dd offset loc_449c0c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x449c00]
dd offset loc_449c00
loc_449bca:
push 03F000000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], edx
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVectorf
test al, al
jne short loc_449bf8
loc_449be5:
add ecx, 0D8h
cmp ecx, offset unk_96ea78
db 07Ch,0C0h ; jl 0x449bb3
xor al, al
pop edi
pop esi
ret
loc_449bf8:
pop edi
mov al, 1
pop esi
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_449c00:
dd offset loc_449be5
dd offset loc_449bca
dd offset loc_449bca
loc_449c0c:
db 00h,02h,02h,02h,02h,02h,02h,02h,01h,01h,01h,02h,02h,02h,02h,02h
db 02h,02h,02h,02h,02h,02h,01h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
