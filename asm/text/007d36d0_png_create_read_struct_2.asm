.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __setjmp3:near
extern a1_0_12_0:byte
extern a1_1_3:byte
extern aApplicationMus:byte
extern aIncompatibleLi:byte
extern aUnknownZlibErr:byte
extern aZlibMemoryErro:byte
extern aZlibVersionErr:byte
extern sub_7d2da0:near
extern sub_7d2e00:near
extern sub_7d34f0:near
extern sub_7d3670:near
extern sub_7da870:near
extern sub_7dead0:near
extern sub_7deb60:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7ded30:near
extern sub_7e13f0:near
extern unk_8830ca:byte
public png_create_read_struct_2
public loc_7d36f7
public loc_7d3732
public loc_7d376a
public loc_7d3774
public loc_7d37a1
public loc_7d37ab
public loc_7d37b9
public loc_7d37cf
public loc_7d37e4
public loc_7d383b
public loc_7d3842
public loc_7d3849
public loc_7d384e
public loc_7d3857
public loc_7d3888
.text segment byte public use32 'CODE'
png_create_read_struct_2:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 01Ch]
push ebx
push esi
push edi
push eax
push ecx
push 1
call near ptr sub_7dead0
add esp, 0Ch
mov dword ptr [ebp - 4], eax
test eax, eax
jne short loc_7d36f7
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7d36f7:
push 0
push eax
call near ptr __setjmp3
mov esi, dword ptr [ebp - 4]
add esp, 8
test eax, eax
je short loc_7d3732
mov edx, dword ptr [esi + 0ACh]
push edx
push esi
call near ptr sub_7dec70
push esi
mov dword ptr [esi + 0ACh], 0
call near ptr sub_7deb60
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7d3732:
mov eax, dword ptr [ebp + 020h]
mov ecx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [ebp + 018h]
push eax
push ecx
push edx
push esi
call near ptr sub_7ded30
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 010h]
mov edx, dword ptr [ebp + 0Ch]
push eax
push ecx
push edx
push esi
call near ptr sub_7d3670
mov edi, dword ptr [ebp + 8]
mov eax, offset a1_0_12_0
mov ecx, edi
add esp, 020h
sub ecx, eax
mov edx, 020000h
loc_7d376a:
mov bl, byte ptr [ecx + eax*1]
cmp bl, byte ptr [eax]
je short loc_7d3774
or dword ptr [esi + 06Ch], edx
loc_7d3774:
mov bl, byte ptr [eax]
inc eax
test bl, bl
jne short loc_7d376a
test dword ptr [esi + 06Ch], edx
je short loc_7d37e4
test edi, edi
je short loc_7d37ab
mov al, byte ptr [edi]
mov cl, byte ptr ds:[a1_0_12_0]
db 03Ah,0C1h ; cmp al, cl
jne short loc_7d37ab
cmp al, 031h
jne short loc_7d37a1
mov cl, byte ptr [edi + 2]
mov dl, byte ptr ds:[unk_8830ca]
db 03Ah,0CAh ; cmp cl, dl
jne short loc_7d37ab
loc_7d37a1:
cmp al, 030h
jne short loc_7d37b9
cmp byte ptr [edi + 2], 039h
jge short loc_7d37b9
loc_7d37ab:
push offset aIncompatibleLi
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d37b9:
cmp byte ptr [edi], 031h
jne short loc_7d37e4
cmp byte ptr [edi + 2], 030h
jne short loc_7d37e4
mov al, byte ptr [edi + 4]
cmp al, 032h
jl short loc_7d37cf
cmp al, 036h
jne short loc_7d37e4
loc_7d37cf:
mov al, byte ptr [edi + 5]
test al, al
jne short loc_7d37e4
push offset aApplicationMus
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d37e4:
push 02000h
push esi
mov dword ptr [esi + 0B0h], 02000h
call near ptr sub_7debd0
mov dword ptr [esi + 0ACh], eax
push 038h
lea edx, [esi + 074h]
mov dword ptr [esi + 094h], offset sub_7d2da0
push offset a1_1_3
mov dword ptr [esi + 098h], offset sub_7d2e00
push edx
mov dword ptr [esi + 09Ch], esi
call near ptr sub_7e13f0
add eax, 6
add esp, 014h
cmp eax, 6
db 077h,015h ; ja 0x7d3849
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d3888]
dd offset loc_7d3888
loc_7d383b:
push offset aZlibMemoryErro
jmp short loc_7d384e
loc_7d3842:
push offset aZlibVersionErr
jmp short loc_7d384e
loc_7d3849:
push offset aUnknownZlibErr
loc_7d384e:
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d3857:
mov eax, dword ptr [esi + 0ACh]
push 0
mov dword ptr [esi + 080h], eax
mov ecx, dword ptr [esi + 0B0h]
push 0
push esi
mov dword ptr [esi + 084h], ecx
call near ptr sub_7da870
add esp, 0Ch
mov eax, esi
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7d3888:
dd offset loc_7d3842
dd offset loc_7d3849
dd offset loc_7d383b
dd offset loc_7d3849
dd offset loc_7d383b
dd offset loc_7d3849
dd offset loc_7d3857
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
