.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _cullZoneCount:byte
extern _cullZones:byte
extern unk_858628:byte
extern unk_c815c2:byte
extern unk_c815c4:byte
extern unk_c815c6:byte
extern unk_c815c8:byte
extern unk_c815ca:byte
extern unk_c815cc:byte
extern unk_c815ce:byte
extern unk_c815d0:byte
extern unk_c815d4:byte
extern unk_c815d5:byte
extern unk_c815d6:byte
extern unk_c815d7:byte
public _ZN10CCullZones22AddMirrorAttributeZoneERK7CVectorfffffftffff
.text segment byte public use32 'CODE'
_ZN10CCullZones22AddMirrorAttributeZoneERK7CVectorfffffftffff:
push ebx
mov ebx, dword ptr [esp + 8]
fld dword ptr [ebx]
push esi
fsub dword ptr [esp + 010h]
push edi
mov edi, dword ptr ds:[_cullZoneCount]
lea esi, [edi + edi*2]
fsub dword ptr [esp + 020h]
shl esi, 3
call near ptr __ftol2
mov word ptr [esi + _cullZones], ax
fld dword ptr [ebx + 4]
fsub dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
call near ptr __ftol2
fld dword ptr [esp + 014h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c815c2], ax
call near ptr __ftol2
fld dword ptr [esp + 018h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c815c4], ax
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
mov word ptr [esi + unk_c815c6], ax
call near ptr __ftol2
fld dword ptr [esp + 020h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c815cc], ax
call near ptr __ftol2
fld dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov word ptr [esi + unk_c815c8], ax
call near ptr __ftol2
fld dword ptr [esp + 028h]
mov word ptr [esi + unk_c815ca], ax
call near ptr __ftol2
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858628]
mov word ptr [esi + unk_c815ce], ax
mov al, byte ptr [esp + 02Ch]
mov byte ptr [esi + unk_c815d7], al
mov dword ptr [esi + unk_c815d0], ecx
call near ptr __ftol2
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858628]
mov byte ptr [esi + unk_c815d4], al
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858628]
mov byte ptr [esi + unk_c815d5], al
call near ptr __ftol2
inc edi
mov dword ptr ds:[_cullZoneCount], edi
pop edi
mov byte ptr [esi + unk_c815d6], al
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
