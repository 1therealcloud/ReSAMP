.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern __ftol2:near
extern sub_44db60:near
extern unk_859a8c:byte
extern unk_859a90:byte
extern unk_96ef90:byte
extern unk_96efd0:byte
extern unk_96f030:byte
extern unk_977b70:byte
extern unk_977b74:byte
extern unk_977b78:byte
public _ZN9CPathFind15UpdateStreamingEb
public loc_450a94
public loc_450aec
public loc_450b26
public loc_450b40
public loc_450b8c
public loc_450b8f
public loc_450bb0
public loc_450bb4
public loc_450bef
public loc_450c24
public loc_450c51
public loc_450c84
public loc_450c90
public loc_450cd7
public loc_450cdc
public loc_450ce0
public loc_450cf0
public loc_450d00
public loc_450d29
public loc_450d36
public loc_450d43
public loc_450d60
.text segment byte public use32 'CODE'
_ZN9CPathFind15UpdateStreamingEb:
sub esp, 014h
mov al, byte ptr [esp + 018h]
test al, al
push ebx
push ebp
push esi
mov ebx, ecx
push edi
mov dword ptr [esp + 014h], ebx
jne short loc_450a94
mov al, byte ptr ds:[unk_96f030]
test al, al
jne short loc_450a94
mov eax, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
xor eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, 0FFFFFE00h
je near ptr loc_450d60
loc_450a94:
xor eax, eax
mov ecx, 010h
mov edi, offset unk_96efd0
rep stosd
mov ecx, 010h
mov edi, offset unk_96ef90
push -1
rep stosd
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_450aec
lea ecx, [esp + 018h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr [eax]
add esp, 8
push 043AF0000h
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr sub_44db60
loc_450aec:
mov al, byte ptr ds:[unk_96f030]
test al, al
je short loc_450b26
mov edx, dword ptr ds:[unk_977b70]
mov eax, dword ptr ds:[unk_977b74]
push 043960000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[unk_977b78]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, ebx
call near ptr sub_44db60
mov byte ptr ds:[unk_96f030], 0
loc_450b26:
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je near ptr loc_450bb4
mov ebp, esi
imul ebp, ebp, 0A18h
nop
loc_450b40:
mov eax, dword ptr [edi + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub ebp, 0A18h
test cl, cl
js short loc_450bb0
mov eax, dword ptr [edi]
add eax, ebp
je short loc_450bb0
mov ecx, dword ptr [eax + 0594h]
cmp ecx, 3
je short loc_450bb0
cmp ecx, 4
je short loc_450bb0
cmp ecx, 5
je short loc_450bb0
cmp ecx, 6
je short loc_450bb0
cmp ecx, 8
je short loc_450bb0
cmp byte ptr [eax + 04A4h], 2
jne short loc_450bb0
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_450b8c
lea eax, [ecx + 030h]
jmp short loc_450b8f
loc_450b8c:
add eax, 4
loc_450b8f:
mov edx, dword ptr [eax]
push 043960000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, ebx
call near ptr sub_44db60
loc_450bb0:
test esi, esi
jne short loc_450b40
loc_450bb4:
mov al, byte ptr [ebx + 03C6Ch]
test al, al
je near ptr loc_450ce0
fld dword ptr [ebx + 03C70h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov ebp, ecx
cmp ebp, 7
jl short loc_450bef
mov ebp, 7
loc_450bef:
fld dword ptr [ebx + 03C74h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov edi, edx
cmp edi, 7
mov dword ptr [esp + 028h], edi
jl short loc_450c24
mov edi, 7
mov dword ptr [esp + 028h], edi
loc_450c24:
fld dword ptr [ebx + 03C78h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov esi, ecx
cmp esi, 7
jl short loc_450c51
mov esi, 7
loc_450c51:
fld dword ptr [ebx + 03C7Ch]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor edx, edx
test eax, eax
setle dl
dec edx
and eax, edx
cmp eax, 7
mov dword ptr [esp + 010h], eax
jl short loc_450c84
mov eax, 7
mov dword ptr [esp + 010h], eax
loc_450c84:
cmp ebp, edi
mov ebx, ebp
jg short loc_450cdc
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_450c90:
cmp esi, eax
jg short loc_450cd7
sub eax, esi
lea edx, [eax + 1]
mov ecx, edx
mov ebp, ecx
shr ecx, 2
mov eax, 01010101h
lea edi, [esi + ebx*8 + unk_96ef90]
rep stosd
mov ecx, ebp
and ecx, 3
rep stosb
mov ecx, edx
shr ecx, 2
mov eax, 01010101h
lea edi, [esi + ebx*8 + unk_96efd0]
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov edi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 010h]
loc_450cd7:
inc ebx
cmp ebx, edi
jle short loc_450c90
loc_450cdc:
mov ebx, dword ptr [esp + 014h]
loc_450ce0:
xor ebp, ebp
add ebx, 0804h
mov dword ptr [esp + 028h], ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_450cf0:
xor esi, esi
lea edi, [ebp + 063A7h]
jmp short loc_450d00
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_450d00:
mov al, byte ptr [esi + ebp*8 + unk_96efd0]
test al, al
mov eax, dword ptr [ebx]
je short loc_450d36
test eax, eax
jne short loc_450d43
mov al, byte ptr [esi + ebp*8 + unk_96ef90]
test al, al
je short loc_450d29
push 4
push edi
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_450d43
loc_450d29:
push 8
push edi
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_450d43
loc_450d36:
test eax, eax
je short loc_450d43
push edi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_450d43:
inc esi
add ebx, 020h
add edi, 8
cmp esi, 8
jl short loc_450d00
mov ebx, dword ptr [esp + 028h]
inc ebp
add ebx, 4
cmp ebp, 8
mov dword ptr [esp + 028h], ebx
jl short loc_450cf0
loc_450d60:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
