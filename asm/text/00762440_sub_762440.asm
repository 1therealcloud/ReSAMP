.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_762440
public loc_762477
public loc_76247f
public loc_762494
.text segment byte public use32 'CODE'
sub_762440:
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, 02Ch
test dword ptr [edi + 8], 01000000h
jne short loc_762494
mov dl, byte ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 0Ch]
xor eax, eax
test dl, 010h
mov ax, word ptr [esi + 082h]
lea ecx, [eax + eax*2]
lea ecx, [ecx*4 + 02Ch]
je short loc_762477
lea ecx, [ecx + eax*4]
loc_762477:
test dl, 8
je short loc_76247f
lea ecx, [ecx + eax*4]
loc_76247f:
mov edx, dword ptr [edi + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [esi + 084h]
pop esi
add edx, eax
lea eax, [ecx + edx*8]
loc_762494:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
