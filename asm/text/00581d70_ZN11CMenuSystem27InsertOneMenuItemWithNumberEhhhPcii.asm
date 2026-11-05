.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem27InsertOneMenuItemWithNumberEhhhPcii
public loc_581da0
public loc_581dac
public loc_581db3
public loc_581de0
public loc_581df3
.text segment byte public use32 'CODE'
_ZN11CMenuSystem27InsertOneMenuItemWithNumberEhhhPcii:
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
je short loc_581dac
mov edi, dword ptr [ecx]
lea edi, [edi + edx*2 + 041h]
nop
loc_581da0:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [edi], dl
inc edi
test dl, dl
jne short loc_581da0
jmp short loc_581db3
loc_581dac:
mov esi, dword ptr [ecx]
mov byte ptr [esi + edx*2 + 041h], 0
loc_581db3:
mov edx, dword ptr [ecx]
mov esi, dword ptr [esp + 01Ch]
mov dword ptr [edx + eax*4 + 0224h], esi
mov edx, dword ptr [ecx]
mov esi, dword ptr [esp + 020h]
mov dword ptr [edx + eax*4 + 02E4h], esi
mov eax, dword ptr [ecx]
xor dl, dl
mov byte ptr [eax + 03F6h], dl
xor esi, esi
mov edi, 0Ch
mov edi, edi
loc_581de0:
mov eax, dword ptr [ecx]
inc dl
cmp byte ptr [esi + eax*1 + 041h], 0
je short loc_581df3
add byte ptr [eax + 03F6h], dl
xor dl, dl
loc_581df3:
add esi, 0Ah
dec edi
jne short loc_581de0
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
