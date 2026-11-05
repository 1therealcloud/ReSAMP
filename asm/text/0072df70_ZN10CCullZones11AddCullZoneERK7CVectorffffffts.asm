.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones22AddTunnelAttributeZoneERK7CVectorfffffft:near
extern __ftol2:near
extern _cullZoneCount2:byte
extern _cullZones2:byte
extern unk_c81f52:byte
extern unk_c81f54:byte
extern unk_c81f56:byte
extern unk_c81f58:byte
extern unk_c81f5a:byte
extern unk_c81f5c:byte
extern unk_c81f5e:byte
extern unk_c81f60:byte
public _ZN10CCullZones11AddCullZoneERK7CVectorffffffts
public loc_72df83
public loc_72dfb1
public loc_72e06d
.text segment byte public use32 'CODE'
_ZN10CCullZones11AddCullZoneERK7CVectorffffffts:
push ebx
mov ebx, dword ptr [esp + 024h]
test bl, bl
push ebp
mov ebp, dword ptr [esp + 0Ch]
js short loc_72df83
test bh, 8
je short loc_72dfb1
loc_72df83:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push ebx
push eax
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push eax
push ecx
push edx
push ebp
call near ptr _ZN10CCullZones22AddTunnelAttributeZoneERK7CVectorfffffft
add esp, 020h
and ebx, 0F77Fh
loc_72dfb1:
test bx, bx
je near ptr loc_72e06d
fld dword ptr [ebp]
push esi
fsub dword ptr [esp + 014h]
push edi
mov edi, dword ptr ds:[_cullZoneCount2]
lea esi, [edi + edi*8]
fsub dword ptr [esp + 024h]
shl esi, 1
call near ptr __ftol2
mov word ptr [esi + _cullZones2], ax
fld dword ptr [ebp + 4]
fsub dword ptr [esp + 01Ch]
fsub dword ptr [esp + 028h]
call near ptr __ftol2
fld dword ptr [esp + 018h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81f52], ax
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81f54], ax
call near ptr __ftol2
fld dword ptr [esp + 020h]
mov word ptr [esi + unk_c81f56], ax
call near ptr __ftol2
fld dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81f5c], ax
call near ptr __ftol2
fld dword ptr [esp + 028h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c81f58], ax
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
mov word ptr [esi + unk_c81f5a], ax
call near ptr __ftol2
inc edi
mov word ptr [esi + unk_c81f5e], ax
mov dword ptr ds:[_cullZoneCount2], edi
pop edi
mov word ptr [esi + unk_c81f60], bx
pop esi
loc_72e06d:
pop ebp
pop ebx
ret
.text ends
end
