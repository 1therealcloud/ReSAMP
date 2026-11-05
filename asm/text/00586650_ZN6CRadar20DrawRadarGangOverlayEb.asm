.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar15DrawAreaOnRadarERK5CRectRK5CRGBAb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo:near
extern _ZN9CTheZones13ZoneInfoArrayE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern __ftol2:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_865034:byte
extern unk_ba1dfb:byte
extern unk_ba1dfc:byte
extern unk_ba1dfd:byte
extern unk_ba1dfe:byte
extern unk_ba1dff:byte
extern unk_ba37a8:byte
extern unk_ba6791:byte
extern unk_ba67a1:byte
extern unk_baa35c:byte
extern unk_baa360:byte
extern unk_baa364:byte
extern unk_baa368:byte
extern unk_baa36c:byte
public _ZN6CRadar20DrawRadarGangOverlayEb
public loc_586690
public loc_5866d0
public loc_586791
public loc_5867b6
public loc_5867d4
public loc_5867f7
public loc_586827
public loc_586850
public loc_586863
public loc_586879
public loc_58687a
.text segment byte public use32 'CODE'
_ZN6CRadar20DrawRadarGangOverlayEb:
mov cl, byte ptr ds:[unk_baa36c]
mov eax, 1
sub esp, 010h
db 084h,0C8h ; test al, cl
jne short loc_586690
or dword ptr ds:[unk_baa36c], eax
mov dword ptr ds:[unk_baa35c], 049742400h
mov dword ptr ds:[unk_baa368], 049742400h
mov dword ptr ds:[unk_baa364], 0C9742400h
mov dword ptr ds:[unk_baa360], 0C9742400h
loc_586690:
mov al, byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE]
test al, al
je near ptr loc_58687a
mov al, byte ptr ds:[unk_ba6791]
test al, al
je near ptr loc_58687a
push ebx
xor ebx, ebx
cmp word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE], bx
jbe near ptr loc_586879
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
push edi
mov edi, offset unk_ba37a8
jmp short loc_5866d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5866d0:
mov ax, word ptr [edi + 0Ch]
test ax, ax
je near ptr loc_586863
movzx esi, ax
imul esi, esi, 011h
test byte ptr [esi + unk_ba1dff], 060h
je near ptr loc_586863
lea eax, [esi + _ZN9CTheZones13ZoneInfoArrayE]
push eax
call near ptr _ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo
add esp, 4
test al, al
je near ptr loc_586863
movsx ecx, word ptr [edi]
movsx edx, word ptr [edi + 6]
movsx eax, word ptr [edi + 8]
mov dword ptr [esp + 014h], ecx
movsx ecx, word ptr [edi + 2]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
fstp dword ptr ds:[unk_baa35c]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
xor eax, eax
mov al, byte ptr [esi + unk_ba1dff]
fstp dword ptr ds:[unk_baa364]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
fstp dword ptr ds:[unk_baa360]
fild dword ptr [esp + 014h]
shr eax, 5
and eax, 3
dec eax
fstp dword ptr ds:[unk_baa368]
je near ptr loc_586827
dec eax
jne near ptr loc_586863
mov al, byte ptr ds:[unk_ba67a1]
test al, al
jne short loc_5867b6
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and edx, 03FFh
test edx, edx
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
jge short loc_586791
fadd dword ptr ds:[unk_858c54]
loc_586791:
fmul dword ptr ds:[unk_865034]
movzx eax, byte ptr [esi + unk_ba1dfe]
mov dword ptr [esp + 014h], eax
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fimul dword ptr [esp + 014h]
jmp short loc_5867f7
loc_5867b6:
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
and ecx, 03FFh
test ecx, ecx
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
jge short loc_5867d4
fadd dword ptr ds:[unk_858c54]
loc_5867d4:
fmul dword ptr ds:[unk_865034]
movzx edx, byte ptr [esi + unk_ba1dfe]
mov dword ptr [esp + 014h], edx
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fimul dword ptr [esp + 014h]
loc_5867f7:
call near ptr __ftol2
mov byte ptr [esp + 010h], al
mov eax, dword ptr [esp + 010h]
xor ecx, ecx
mov cl, byte ptr [esi + unk_ba1dfd]
push ebp
push eax
xor edx, edx
mov dl, byte ptr [esi + unk_ba1dfc]
xor eax, eax
mov al, byte ptr [esi + unk_ba1dfb]
push ecx
lea ecx, [esp + 024h]
push edx
push eax
jmp short loc_586850
loc_586827:
xor ecx, ecx
mov cl, byte ptr [esi + unk_ba1dfe]
push ebp
xor edx, edx
mov dl, byte ptr [esi + unk_ba1dfd]
xor eax, eax
mov al, byte ptr [esi + unk_ba1dfc]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + unk_ba1dfb]
push edx
push eax
push ecx
lea ecx, [esp + 030h]
loc_586850:
call near ptr _ZN5CRGBAC2Ehhhh
push eax
push offset unk_baa35c
call near ptr _ZN6CRadar15DrawAreaOnRadarERK5CRectRK5CRGBAb
add esp, 0Ch
loc_586863:
movzx edx, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
inc ebx
add edi, 020h
cmp ebx, edx
jl near ptr loc_5866d0
pop edi
pop esi
pop ebp
loc_586879:
pop ebx
loc_58687a:
add esp, 010h
ret
db 090h,090h
.text ends
end
