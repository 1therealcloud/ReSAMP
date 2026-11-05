.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9ConvR8G8B8A8ToA1R5G5B5:near
extern _D3D9ConvR8G8B8A8ToA4R4G4B4:near
extern _D3D9ConvR8G8B8A8ToA8B8G8R8:near
extern _D3D9ConvR8G8B8A8ToA8L8:near
extern _D3D9ConvR8G8B8A8ToA8R3G3B2:near
extern _D3D9ConvR8G8B8A8ToA8R8G8B8:near
extern _D3D9ConvR8G8B8A8ToL16:near
extern _D3D9ConvR8G8B8A8ToL6V5U5:near
extern _D3D9ConvR8G8B8A8ToL8:near
extern _D3D9ConvR8G8B8A8ToR4G4B4:near
extern _D3D9ConvR8G8B8A8ToR5G5B5:near
extern _D3D9ConvR8G8B8A8ToR5G6B5:near
extern _D3D9ConvR8G8B8A8ToV8U8:near
extern _D3D9ConvR8G8B8A8ToX8B8G8R8:near
extern _D3D9ConvR8G8B8A8ToX8R8G8B8:near
public _D3D9SelectConvertFn
public loc_80082d
public loc_800833
public loc_800839
public loc_80083f
public loc_800845
public loc_80084b
public loc_800851
public loc_800857
public loc_80085d
public loc_800863
public loc_800869
public loc_80086f
public loc_800875
public loc_80087b
public loc_800881
public loc_800886
public loc_800888
public loc_8008c8
.text segment byte public use32 'CODE'
_D3D9SelectConvertFn:
mov ecx, dword ptr [esp + 4]
xor eax, eax
add ecx, -015h
cmp ecx, 060h
db 077h,068h ; ja 0x800886
xor edx, edx
db 08Ah,091h ; mov dl, byte ptr [ecx + 0x8008c8]
dd offset loc_8008c8
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x800888]
dd offset loc_800888
loc_80082d:
mov eax, offset _D3D9ConvR8G8B8A8ToR5G5B5
ret
loc_800833:
mov eax, offset _D3D9ConvR8G8B8A8ToR5G6B5
ret
loc_800839:
mov eax, offset _D3D9ConvR8G8B8A8ToA1R5G5B5
ret
loc_80083f:
mov eax, offset _D3D9ConvR8G8B8A8ToA4R4G4B4
ret
loc_800845:
mov eax, offset _D3D9ConvR8G8B8A8ToA8R3G3B2
ret
loc_80084b:
mov eax, offset _D3D9ConvR8G8B8A8ToL8
ret
loc_800851:
mov eax, offset _D3D9ConvR8G8B8A8ToX8R8G8B8
ret
loc_800857:
mov eax, offset _D3D9ConvR8G8B8A8ToA8R8G8B8
ret
loc_80085d:
mov eax, offset _D3D9ConvR8G8B8A8ToR4G4B4
ret
loc_800863:
mov eax, offset _D3D9ConvR8G8B8A8ToA8L8
ret
loc_800869:
mov eax, offset _D3D9ConvR8G8B8A8ToL16
ret
loc_80086f:
mov eax, offset _D3D9ConvR8G8B8A8ToV8U8
ret
loc_800875:
mov eax, offset _D3D9ConvR8G8B8A8ToL6V5U5
ret
loc_80087b:
mov eax, offset _D3D9ConvR8G8B8A8ToA8B8G8R8
ret
loc_800881:
mov eax, offset _D3D9ConvR8G8B8A8ToX8B8G8R8
loc_800886:
ret
nop
loc_800888:
dd offset loc_800857
dd offset loc_800851
dd offset loc_800833
dd offset loc_80082d
dd offset loc_800839
dd offset loc_80083f
dd offset loc_800845
dd offset loc_80085d
dd offset loc_80087b
dd offset loc_800881
dd offset loc_80084b
dd offset loc_800863
dd offset loc_80086f
dd offset loc_800875
dd offset loc_800869
dd offset loc_800886
loc_8008c8:
db 00h,01h,02h,03h,04h,05h,0Fh,0Fh,06h,07h,0Fh,08h,09h,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Ah,0Bh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Ch,0Dh,09h,08h,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Eh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,0Fh
db 0Ch,090h,090h,090h,090h,090h,090h,090h
.text ends
end
