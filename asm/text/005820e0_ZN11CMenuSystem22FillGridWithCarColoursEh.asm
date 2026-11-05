.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
extern _ZN17CVehicleModelInfo21ms_vehicleColourTableE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CRGBAC2Ev:near
extern _ZN5CRGBAD2Ev:near
extern __vector_constructor:near
extern __vector_destructor:near
extern _eh_handler_5820e0:near
public _ZN11CMenuSystem22FillGridWithCarColoursEh
public loc_582130
public loc_582170
public loc_5821b1
public loc_582206
public loc_582227
public loc_582267
.text segment byte public use32 'CODE'
_ZN11CMenuSystem22FillGridWithCarColoursEh:
push -1
push offset _eh_handler_5820e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0114h
push ebx
push ebp
push esi
push edi
push offset _ZN5CRGBAD2Ev
push offset _ZN5CRGBAC2Ev
push 040h
push 4
lea eax, [esp + 034h]
push eax
call near ptr __vector_constructor
mov dword ptr [esp + 012Ch], 0
lea esi, [esp + 026h]
mov edi, 040h
jmp short loc_582130
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_582130:
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
mov cl, byte ptr [eax]
mov byte ptr [esi - 2], cl
mov dl, byte ptr [eax + 1]
mov byte ptr [esi - 1], dl
mov cl, byte ptr [eax + 2]
mov byte ptr [esi], cl
mov dl, byte ptr [eax + 3]
mov byte ptr [esi + 1], dl
add esi, 4
dec edi
jne short loc_582130
xor bl, bl
mov byte ptr [esp + 011h], bl
mov byte ptr [esp + 010h], 1
jmp short loc_582170
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_582170:
movzx eax, bl
mov eax, dword ptr [eax*4 + _ZN17CVehicleModelInfo21ms_vehicleColourTableE]
mov dword ptr [esp + 01Ch], eax
mov ecx, dword ptr [esp + 01Eh]
mov edx, dword ptr [esp + 01Dh]
push 0FFh
push ecx
push edx
push eax
lea ecx, [esp + 024h]
mov byte ptr [esp + 023h], bl
call near ptr _ZN5CRGBAC2Ehhhh
movzx eax, byte ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 014h]
mov byte ptr [esp + 012h], 0
lea ecx, [esp + 025h]
loc_5821b1:
cmp byte ptr [esp + 010h], 1
jbe short loc_582206
movzx edi, byte ptr [ecx - 1]
movzx edx, al
lea esi, [edi - 0Fh]
cmp edx, esi
jle short loc_582206
movzx edx, byte ptr [ecx]
movzx esi, ah
add edx, -0Fh
cmp esi, edx
jle short loc_582206
movzx esi, byte ptr [ecx + 1]
movzx edx, byte ptr [esp + 016h]
lea ebp, [esi - 0Fh]
cmp edx, ebp
jle short loc_582206
lea ebp, [edi + 0Fh]
movzx edi, al
cmp edi, ebp
jge short loc_582206
movzx edi, byte ptr [ecx]
lea ebp, [edi + 0Fh]
movzx edi, ah
cmp edi, ebp
jge short loc_582206
add esi, 0Fh
cmp edx, esi
jge short loc_582206
mov byte ptr [esp + 012h], 1
loc_582206:
mov edx, dword ptr [esp + 018h]
add ecx, 4
dec edx
mov dword ptr [esp + 018h], edx
jne short loc_5821b1
mov cl, byte ptr [esp + 012h]
test cl, cl
je short loc_582227
inc bl
cmp bl, 080h
jb short loc_582267
mov bl, byte ptr [esp + 013h]
loc_582227:
mov dl, byte ptr [esp + 011h]
movzx ecx, dl
mov byte ptr [esp + ecx*4 + 025h], ah
mov byte ptr [esp + ecx*4 + 024h], al
mov ax, word ptr [esp + 016h]
mov byte ptr [esp + ecx*4 + 027h], ah
mov byte ptr [esp + ecx*4 + 026h], al
movzx eax, byte ptr [esp + 0134h]
mov eax, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [ecx + eax*1], bl
mov al, byte ptr [esp + 010h]
inc dl
inc al
mov byte ptr [esp + 011h], dl
mov byte ptr [esp + 010h], al
xor bl, bl
loc_582267:
cmp byte ptr [esp + 010h], 041h
jb near ptr loc_582170
push offset _ZN5CRGBAD2Ev
push 040h
push 4
lea ecx, [esp + 030h]
push ecx
mov dword ptr [esp + 013Ch], 0FFFFFFFFh
call near ptr __vector_destructor
mov ecx, dword ptr [esp + 0124h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0120h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
