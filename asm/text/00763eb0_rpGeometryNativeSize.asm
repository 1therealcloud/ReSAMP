.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpGeometryNativeSize
public loc_763ef9
public loc_763f0b
public loc_763f13
.text segment byte public use32 'CODE'
__rpGeometryNativeSize:
mov ecx, dword ptr [esp + 4]
sub esp, 0A4h
xor eax, eax
test dword ptr [ecx + 8], 01000000h
je short loc_763f13
push esi
mov esi, dword ptr [ecx + 058h]
lea edx, [esp + 4]
push edi
mov eax, dword ptr [esi + 04Ch]
mov edi, dword ptr [esi + 8]
push edx
lea edx, [esp + 010h]
mov ecx, dword ptr [eax]
push edx
push eax
add edi, 014h
call dword ptr [ecx + 010h]
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [esp + 8]
lea edx, [eax + ecx*4]
lea ecx, [esi + 030h]
lea eax, [edi + edx*2 + 4]
mov edx, 2
loc_763ef9:
mov edi, dword ptr [ecx - 8]
add eax, 010h
test edi, edi
je short loc_763f0b
mov edi, dword ptr [esi + 054h]
imul edi, dword ptr [ecx]
add eax, edi
loc_763f0b:
add ecx, 010h
dec edx
jne short loc_763ef9
pop edi
pop esi
loc_763f13:
add esp, 0A4h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
