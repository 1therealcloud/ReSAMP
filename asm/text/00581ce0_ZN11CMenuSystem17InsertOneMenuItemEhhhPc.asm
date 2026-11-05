.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem17InsertOneMenuItemEhhhPc
public loc_581d10
public loc_581d1c
public loc_581d23
public loc_581d50
public loc_581d63
.text segment byte public use32 'CODE'
_ZN11CMenuSystem17InsertOneMenuItemEhhhPc:
movzx eax, byte ptr [esp + 8]
movzx ecx, byte ptr [esp + 0Ch]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
movzx ecx, byte ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 014h]
test esi, esi
push edi
lea edx, [eax + eax*4]
lea ecx, [ecx*4 + _ZN11CMenuSystem9MenuInUseE]
je short loc_581d1c
mov edi, dword ptr [ecx]
lea edi, [edi + edx*2 + 041h]
nop
loc_581d10:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
test dl, dl
jne short loc_581d10
jmp short loc_581d23
loc_581d1c:
mov esi, dword ptr [ecx]
mov byte ptr [esi + edx*2 + 041h], 0
loc_581d23:
mov esi, dword ptr [ecx]
or edx, 0FFFFFFFFh
mov dword ptr [esi + eax*4 + 0224h], edx
mov esi, dword ptr [ecx]
mov dword ptr [esi + eax*4 + 02E4h], edx
mov eax, dword ptr [ecx]
xor dl, dl
mov byte ptr [eax + 03F6h], dl
xor esi, esi
mov edi, 0Ch
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_581d50:
mov eax, dword ptr [ecx]
inc dl
cmp byte ptr [esi + eax*1 + 041h], 0
je short loc_581d63
add byte ptr [eax + 03F6h], dl
xor dl, dl
loc_581d63:
add esi, 0Ah
dec edi
jne short loc_581d50
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
