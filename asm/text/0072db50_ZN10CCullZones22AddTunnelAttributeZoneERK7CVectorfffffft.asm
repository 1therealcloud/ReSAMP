.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _cullZoneCount3:byte
extern _cullZones3:byte
extern unk_c81c82:byte
extern unk_c81c84:byte
extern unk_c81c86:byte
extern unk_c81c88:byte
extern unk_c81c8a:byte
extern unk_c81c8c:byte
extern unk_c81c8e:byte
extern unk_c81c90:byte
public _ZN10CCullZones22AddTunnelAttributeZoneERK7CVectorfffffft
.text segment byte public use32 'CODE'
_ZN10CCullZones22AddTunnelAttributeZoneERK7CVectorfffffft:
push ebx
mov ebx, dword ptr [esp + 8]
fld dword ptr [ebx]
push esi
fsub dword ptr [esp + 010h]
push edi
mov edi, dword ptr ds:[_cullZoneCount3]
lea esi, [edi + edi*8]
fsub dword ptr [esp + 020h]
shl esi, 1
call near ptr __ftol2
mov word ptr [esi + _cullZones3], ax
fld dword ptr [ebx + 4]
fsub dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
call near ptr __ftol2
fld dword ptr [esp + 014h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81c82], ax
call near ptr __ftol2
fld dword ptr [esp + 018h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81c84], ax
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
mov word ptr [esi + unk_c81c86], ax
call near ptr __ftol2
fld dword ptr [esp + 020h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81c8c], ax
call near ptr __ftol2
fld dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81c88], ax
call near ptr __ftol2
fld dword ptr [esp + 028h]
mov word ptr [esi + unk_c81c8a], ax
call near ptr __ftol2
mov word ptr [esi + unk_c81c8e], ax
mov ax, word ptr [esp + 02Ch]
inc edi
mov dword ptr ds:[_cullZoneCount3], edi
pop edi
mov word ptr [esi + unk_c81c90], ax
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
