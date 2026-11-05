.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_8266f0
public loc_826710
public loc_82672c
public loc_826744
public loc_82674c
public loc_826760
public loc_82678c
public loc_8267b0
public loc_8267d0
public loc_8267f0
public loc_8267f8
public loc_826800
public loc_826808
public loc_826810
public loc_826818
public loc_826820
public loc_826833
public loc_82683c
public loc_82684c
public loc_826854
public loc_826860
public loc_826874
public loc_82688c
public loc_8268b4
public loc_8268c0
public loc_8268d8
public loc_8268ec
public loc_826910
public loc_826938
public loc_826988
public loc_82698c
public loc_826994
public loc_82699c
public loc_8269a4
public loc_8269ac
public loc_8269b4
public loc_8269bc
public loc_8269cf
public loc_8269d8
public loc_8269e8
public loc_8269f0
public loc_826a00
public loc_826a14
.text segment byte public use32 'CODE'
sub_8266f0:
push ebp
mov ebp, esp
push edi
push esi
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 8]
mov eax, ecx
mov edx, ecx
add eax, esi
cmp edi, esi
jbe short loc_826710
cmp edi, eax
db 0Fh,082h,07Ch,01h,00h,00h ; jb 0x82688c
loc_826710:
test edi, 3
db 075h,014h ; jne 0x82672c
shr ecx, 2
and edx, 3
cmp ecx, 8
db 072h,029h ; jb 0x82674c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x82683c]
dd offset loc_82683c
loc_82672c:
mov eax, edi
mov edx, 3
sub ecx, 4
db 072h,0Ch ; jb 0x826744
and eax, 3
add ecx, eax
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x826750]
dd offset sub_8266f0+96
loc_826744:
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x82684c]
dd offset loc_82684c
nop
loc_82674c:
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x8267d0]
dd offset loc_8267d0
nop
dd offset loc_826760
dd offset loc_82678c
dd offset loc_8267b0
loc_826760:
and edx, ecx
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov al, byte ptr [esi + 2]
shr ecx, 2
mov byte ptr [edi + 2], al
add esi, 3
add edi, 3
cmp ecx, 8
db 072h,0CCh ; jb 0x82674c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x82683c]
dd offset loc_82683c
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_82678c:
and edx, ecx
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
shr ecx, 2
mov byte ptr [edi + 1], al
add esi, 2
add edi, 2
cmp ecx, 8
db 072h,0A6h ; jb 0x82674c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x82683c]
dd offset loc_82683c
nop
loc_8267b0:
and edx, ecx
mov al, byte ptr [esi]
mov byte ptr [edi], al
add esi, 1
shr ecx, 2
add edi, 1
cmp ecx, 8
db 072h,088h ; jb 0x82674c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x82683c]
dd offset loc_82683c
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_8267d0:
dd offset loc_826833
dd offset loc_826820
dd offset loc_826818
dd offset loc_826810
dd offset loc_826808
dd offset loc_826800
dd offset loc_8267f8
dd offset loc_8267f0
loc_8267f0:
mov eax, dword ptr [esi + ecx*4 - 01Ch]
mov dword ptr [edi + ecx*4 - 01Ch], eax
loc_8267f8:
mov eax, dword ptr [esi + ecx*4 - 018h]
mov dword ptr [edi + ecx*4 - 018h], eax
loc_826800:
mov eax, dword ptr [esi + ecx*4 - 014h]
mov dword ptr [edi + ecx*4 - 014h], eax
loc_826808:
mov eax, dword ptr [esi + ecx*4 - 010h]
mov dword ptr [edi + ecx*4 - 010h], eax
loc_826810:
mov eax, dword ptr [esi + ecx*4 - 0Ch]
mov dword ptr [edi + ecx*4 - 0Ch], eax
loc_826818:
mov eax, dword ptr [esi + ecx*4 - 8]
mov dword ptr [edi + ecx*4 - 8], eax
loc_826820:
mov eax, dword ptr [esi + ecx*4 - 4]
mov dword ptr [edi + ecx*4 - 4], eax
lea eax, [ecx*4]
add esi, eax
add edi, eax
loc_826833:
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x82683c]
dd offset loc_82683c
mov edi, edi
loc_82683c:
dd offset loc_82684c
dd offset loc_826854
dd offset loc_826860
dd offset loc_826874
loc_82684c:
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_826854:
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_826860:
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_826874:
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_82688c:
lea esi, [ecx + esi*1 - 4]
lea edi, [ecx + edi*1 - 4]
test edi, 3
db 075h,024h ; jne 0x8268c0
shr ecx, 2
and edx, 3
cmp ecx, 8
db 072h,0Dh ; jb 0x8268b4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x8269d8]
dd offset loc_8269d8
mov edi, edi
loc_8268b4:
neg ecx
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x826988]
dd offset loc_826988
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_8268c0:
mov eax, edi
mov edx, 3
cmp ecx, 4
db 072h,0Ch ; jb 0x8268d8
and eax, 3
sub ecx, eax
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x8268dc]
dd offset sub_8266f0+492
loc_8268d8:
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x8269d8]
dd offset loc_8269d8
nop
dd offset loc_8268ec
dd offset loc_826910
dd offset loc_826938
loc_8268ec:
mov al, byte ptr [esi + 3]
and edx, ecx
mov byte ptr [edi + 3], al
sub esi, 1
shr ecx, 2
sub edi, 1
cmp ecx, 8
db 072h,0B2h ; jb 0x8268b4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x8269d8]
dd offset loc_8269d8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_826910:
mov al, byte ptr [esi + 3]
and edx, ecx
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
shr ecx, 2
mov byte ptr [edi + 2], al
sub esi, 2
sub edi, 2
cmp ecx, 8
db 072h,088h ; jb 0x8268b4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x8269d8]
dd offset loc_8269d8
nop
loc_826938:
mov al, byte ptr [esi + 3]
and edx, ecx
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov al, byte ptr [esi + 1]
shr ecx, 2
mov byte ptr [edi + 1], al
sub esi, 3
sub edi, 3
cmp ecx, 8
db 0Fh,082h,056h,0FFh,0FFh,0FFh ; jb 0x8268b4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x8269d8]
dd offset loc_8269d8
db 08Dh,049h,00h ; lea ecx, [ecx]
dd offset loc_82698c
dd offset loc_826994
dd offset loc_82699c
dd offset loc_8269a4
dd offset loc_8269ac
dd offset loc_8269b4
dd offset loc_8269bc
loc_826988:
dd offset loc_8269cf
loc_82698c:
mov eax, dword ptr [esi + ecx*4 + 01Ch]
mov dword ptr [edi + ecx*4 + 01Ch], eax
loc_826994:
mov eax, dword ptr [esi + ecx*4 + 018h]
mov dword ptr [edi + ecx*4 + 018h], eax
loc_82699c:
mov eax, dword ptr [esi + ecx*4 + 014h]
mov dword ptr [edi + ecx*4 + 014h], eax
loc_8269a4:
mov eax, dword ptr [esi + ecx*4 + 010h]
mov dword ptr [edi + ecx*4 + 010h], eax
loc_8269ac:
mov eax, dword ptr [esi + ecx*4 + 0Ch]
mov dword ptr [edi + ecx*4 + 0Ch], eax
loc_8269b4:
mov eax, dword ptr [esi + ecx*4 + 8]
mov dword ptr [edi + ecx*4 + 8], eax
loc_8269bc:
mov eax, dword ptr [esi + ecx*4 + 4]
mov dword ptr [edi + ecx*4 + 4], eax
lea eax, [ecx*4]
add esi, eax
add edi, eax
loc_8269cf:
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x8269d8]
dd offset loc_8269d8
mov edi, edi
loc_8269d8:
dd offset loc_8269e8
dd offset loc_8269f0
dd offset loc_826a00
dd offset loc_826a14
loc_8269e8:
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_8269f0:
mov al, byte ptr [esi + 3]
mov byte ptr [edi + 3], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_826a00:
mov al, byte ptr [esi + 3]
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_826a14:
mov al, byte ptr [esi + 3]
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
.text ends
end
