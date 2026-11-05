.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarage19IsPointInsideGarageE7CVector:near
extern _ZN8CGarages8aGaragesE:byte
extern unk_96ea78:byte
public _ZN8CGarages26IsPointWithinHideOutGarageER7CVector
public loc_448910
public loc_44892a
public loc_44894c
public loc_44895f
public loc_448964
public loc_44896c
.text segment byte public use32 'CODE'
_ZN8CGarages26IsPointWithinHideOutGarageER7CVector:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edx, offset _ZN8CGarages8aGaragesE
jmp short loc_448910
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_448910:
movzx eax, byte ptr [edx + 04Ch]
add eax, -010h
cmp eax, 01Dh
db 077h,030h ; ja 0x44894c
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x44896c]
dd offset loc_44896c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x448964]
dd offset loc_448964
loc_44892a:
sub esp, 0Ch
mov ecx, esi
mov edi, dword ptr [ecx]
mov eax, esp
mov dword ptr [eax], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 4], edi
mov dword ptr [eax + 8], ecx
mov ecx, edx
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVector
test al, al
jne short loc_44895f
loc_44894c:
add edx, 0D8h
cmp edx, offset unk_96ea78
db 07Ch,0B6h ; jl 0x448910
xor al, al
pop edi
pop esi
ret
loc_44895f:
pop edi
mov al, 1
pop esi
ret
loc_448964:
dd offset loc_44892a
dd offset loc_44894c
loc_44896c:
db 00h,00h,00h,01h,01h,01h,01h,01h,00h,00h,00h,00h,00h,00h,00h,00h
db 00h,01h,01h,01h,01h,01h,01h,00h,00h,00h,00h,01h,01h,00h,090h,090h
db 090h,090h,090h,090h
.text ends
end
