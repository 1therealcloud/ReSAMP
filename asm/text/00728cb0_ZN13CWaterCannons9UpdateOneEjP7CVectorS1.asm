.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CWaterCannon15Update_NewInputEP7CVectorS1_:near
extern _ZN12CWaterCannon4InitEv:near
extern _ZN13CWaterCannons8aCannonsE:byte
public _ZN13CWaterCannons9UpdateOneEjP7CVectorS1_
public loc_728cc0
public loc_728cd8
public loc_728ce0
public loc_728cfd
public loc_728d60
public loc_728d8f
.text segment byte public use32 'CODE'
_ZN13CWaterCannons9UpdateOneEjP7CVectorS1_:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
xor eax, eax
jmp short loc_728cc0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_728cc0:
movsx ecx, ax
imul ecx, ecx, 03CCh
cmp dword ptr [ecx + _ZN13CWaterCannons8aCannonsE], edi
je short loc_728cfd
inc eax
db 066h,03Dh,03h,00h ; cmp ax, 3
jl short loc_728cc0
loc_728cd8:
xor eax, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_728ce0:
movsx ecx, ax
imul ecx, ecx, 03CCh
mov edx, dword ptr [ecx + _ZN13CWaterCannons8aCannonsE]
test edx, edx
je short loc_728d60
inc eax
db 066h,03Dh,03h,00h ; cmp ax, 3
jl short loc_728ce0
pop edi
pop esi
ret
loc_728cfd:
db 066h,03Dh,03h,00h ; cmp ax, 3
jge short loc_728cd8
movsx eax, ax
imul eax, eax, 03CCh
add eax, offset _ZN13CWaterCannons8aCannonsE
movsx ecx, word ptr [eax + 4]
inc ecx
lea edx, [ecx + ecx*2]
lea ecx, [eax + edx*4]
mov edx, dword ptr [esp + 010h]
mov esi, dword ptr [edx]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
movsx ecx, word ptr [eax + 4]
add ecx, 021h
lea ecx, [ecx + ecx*2]
lea edx, [eax + ecx*4]
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [ecx]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
movsx edx, word ptr [eax + 4]
pop edi
mov byte ptr [edx + eax*1 + 030Ch], 1
pop esi
ret
loc_728d60:
db 066h,03Dh,03h,00h ; cmp ax, 3
jge short loc_728d8f
movsx esi, ax
imul esi, esi, 03CCh
lea esi, [esi + _ZN13CWaterCannons8aCannonsE]
mov ecx, esi
call near ptr _ZN12CWaterCannon4InitEv
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
push edx
push eax
mov ecx, esi
mov dword ptr [esi], edi
call near ptr _ZN12CWaterCannon15Update_NewInputEP7CVectorS1_
loc_728d8f:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
