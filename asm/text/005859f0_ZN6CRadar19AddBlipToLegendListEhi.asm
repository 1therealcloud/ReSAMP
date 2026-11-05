.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar13MapLegendListE:byte
extern _ZN6CRadar13ms_RadarTraceE:byte
extern _ZN6CRadar15ArrowBlipColourE:byte
extern _ZN6CRadar16MapLegendCounterE:byte
extern _ZN6CRadar19GetRadarTraceColourEjh:near
extern unk_ba67a1:byte
extern unk_ba8715:byte
extern unk_ba8716:byte
public _ZN6CRadar19AddBlipToLegendListEhi
public loc_585a2f
public loc_585a40
public loc_585a45
public loc_585a49
public loc_585a4b
public loc_585a60
public loc_585a67
public loc_585b0c
public loc_585b0e
public loc_585b10
.text segment byte public use32 'CODE'
_ZN6CRadar19AddBlipToLegendListEhi:
push ecx
mov al, byte ptr ds:[unk_ba67a1]
test al, al
db 0Fh,084h,010h,01h,00h,00h ; je 0x585b0e
mov al, byte ptr [esp + 8]
test al, al
mov ecx, dword ptr [esp + 0Ch]
push ebx
push edi
mov bl, cl
db 074h,03Dh ; je 0x585a4b
xor edx, edx
lea eax, [ecx + ecx*4]
shl eax, 3
mov dl, byte ptr [eax + unk_ba8716]
shr edx, 2
and edx, 0Fh
dec edx
cmp edx, 3
db 077h,021h ; ja 0x585a49
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x585b10]
dd offset loc_585b10
loc_585a2f:
mov bl, byte ptr [eax + unk_ba8715]
shr bl, 3
and bl, 1
or bl, 0FCh
jmp short loc_585a4b
loc_585a40:
or bl, 0FFh
jmp short loc_585a4b
loc_585a45:
mov bl, 0FEh
jmp short loc_585a4b
loc_585a49:
mov bl, 0FBh
loc_585a4b:
push esi
xor dl, dl
movsx di, bl
mov eax, offset _ZN6CRadar13MapLegendListE
mov esi, 0AFh
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_585a60:
cmp di, word ptr [eax]
jne short loc_585a67
mov dl, 1
loc_585a67:
add eax, 2
dec esi
jne short loc_585a60
test dl, dl
pop esi
jne near ptr loc_585b0c
mov ax, word ptr ds:[_ZN6CRadar16MapLegendCounterE]
movzx edx, ax
inc ax
mov word ptr ds:[_ZN6CRadar16MapLegendCounterE], ax
mov al, byte ptr [esp + 010h]
test al, al
mov word ptr [edx*2 + _ZN6CRadar13MapLegendListE], di
je short loc_585b0c
lea eax, [ecx + ecx*4]
shl eax, 3
xor ecx, ecx
mov cl, byte ptr [eax + unk_ba8715]
mov eax, dword ptr [eax + _ZN6CRadar13ms_RadarTraceE]
xor edx, edx
mov dl, cl
shr dl, 3
and ecx, 0FFFFFF01h
and edx, 0FFFFFF01h
push edx
push ecx
push eax
call near ptr _ZN6CRadar19GetRadarTraceColourEjh
add esp, 0Ch
mov ecx, eax
push 0FFh
shr ecx, 8
mov edx, eax
push ecx
shr edx, 010h
push edx
shr eax, 018h
push eax
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
movsx ecx, bl
shl ecx, 2
mov edx, ecx
mov ecx, offset _ZN6CRadar15ArrowBlipColourE
sub ecx, edx
mov dl, byte ptr [eax]
mov byte ptr [ecx], dl
mov dl, byte ptr [eax + 1]
mov byte ptr [ecx + 1], dl
mov dl, byte ptr [eax + 2]
mov byte ptr [ecx + 2], dl
mov al, byte ptr [eax + 3]
mov byte ptr [ecx + 3], al
loc_585b0c:
pop edi
pop ebx
loc_585b0e:
pop ecx
ret
loc_585b10:
dd offset loc_585a2f
dd offset loc_585a2f
dd offset loc_585a45
dd offset loc_585a40
.text ends
end
