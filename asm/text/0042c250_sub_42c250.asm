.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public sub_42c250
public loc_42c26c
public loc_42c297
public loc_42c29b
public loc_42c2a0
.text segment byte public use32 'CODE'
sub_42c250:
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ecx, dword ptr [edi + 8]
test ecx, ecx
je short loc_42c29b
mov esi, dword ptr [edi + 4]
mov edx, ecx
imul edx, edx, 0A18h
lea ebx, [ebx]
loc_42c26c:
mov al, byte ptr [ecx + esi*1 - 1]
dec ecx
sub edx, 0A18h
test al, al
js short loc_42c297
mov eax, dword ptr [edi]
add eax, edx
je short loc_42c297
mov al, byte ptr [eax + 03BAh]
cmp al, 02Dh
je short loc_42c2a0
cmp al, 02Eh
je short loc_42c2a0
cmp al, 031h
je short loc_42c2a0
cmp al, 032h
je short loc_42c2a0
loc_42c297:
test ecx, ecx
jne short loc_42c26c
loc_42c29b:
pop edi
xor al, al
pop esi
ret
loc_42c2a0:
pop edi
mov al, 1
pop esi
ret
db 0EBh,04Ch ; jmp 0x42c2f3
in al, dx
dec ecx
nop
nop
nop
nop
nop
nop
nop
.text ends
end
