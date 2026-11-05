.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
public _ZN23CAECollisionAudioEntity16UpdateParametersEP8CAESounds
public loc_4da390
public loc_4da3bb
public loc_4da3e6
public loc_4da40d
public loc_4da420
public loc_4da433
public loc_4da476
public loc_4da47c
public loc_4da490
.text segment byte public use32 'CODE'
_ZN23CAECollisionAudioEntity16UpdateParametersEP8CAESounds:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0Ch]
dec eax
cmp eax, 07Fh
db 0Fh,087h,08Bh,00h,00h,00h ; ja 0x4da40d
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4da490]
dd offset loc_4da490
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4da47c]
dd offset loc_4da47c
loc_4da390:
cmp word ptr [esp + 0Ch], 0
jl near ptr loc_4da476
fld dword ptr [esi + 010h]
call near ptr __ftol2
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb near ptr loc_4da476
mov dword ptr [esi + 01Ch], 03F0F5C29h
pop esi
ret 8
loc_4da3bb:
cmp word ptr [esp + 0Ch], 0
jl near ptr loc_4da476
fld dword ptr [esi + 010h]
call near ptr __ftol2
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb near ptr loc_4da476
mov dword ptr [esi + 01Ch], 03FA147AEh
pop esi
ret 8
loc_4da3e6:
cmp word ptr [esp + 0Ch], 0
jl near ptr loc_4da476
fld dword ptr [esi + 010h]
call near ptr __ftol2
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb short loc_4da476
mov dword ptr [esi + 01Ch], 03F70A3D7h
pop esi
ret 8
loc_4da40d:
cmp word ptr [esp + 0Ch], -1
jne short loc_4da476
xor eax, eax
lea edx, [ecx + 0210h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4da420:
cmp dword ptr [edx], esi
je short loc_4da433
inc eax
add edx, 014h
cmp eax, 012Ch
jl short loc_4da420
pop esi
ret 8
loc_4da433:
lea edx, [eax + eax*4 + 082h]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
mov dword ptr [ecx + edx*4], 0
mov dl, 0C3h
mov dword ptr [eax + 020Ch], 0
mov byte ptr [eax + 0219h], dl
mov byte ptr [eax + 021Ah], dl
mov dword ptr [eax + 0210h], 0
mov byte ptr [eax + 0218h], 0
dec dword ptr [ecx + 0204h]
loc_4da476:
pop esi
ret 8
mov edi, edi
loc_4da47c:
dd offset loc_4da476
dd offset loc_4da3bb
dd offset loc_4da3e6
dd offset loc_4da390
dd offset loc_4da40d
loc_4da490:
db 00h,01h,02h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h
.text ends
end
