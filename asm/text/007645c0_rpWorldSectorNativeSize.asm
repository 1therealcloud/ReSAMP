.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorGetWorld:near
public __rpWorldSectorNativeSize
public loc_76461e
public loc_764630
public loc_76463f
.text segment byte public use32 'CODE'
__rpWorldSectorNativeSize:
sub esp, 0A4h
push esi
mov esi, dword ptr [esp + 0ACh]
push edi
xor edi, edi
mov eax, dword ptr [esi + 034h]
test eax, eax
je short loc_76463f
push esi
call near ptr _RpWorldSectorGetWorld
mov ecx, dword ptr [eax + 8]
add esp, 4
test ecx, 01000000h
je short loc_76463f
mov esi, dword ptr [esi + 034h]
lea edx, [esp + 8]
push edx
lea edx, [esp + 010h]
mov eax, dword ptr [esi + 04Ch]
mov edi, dword ptr [esi + 8]
push edx
push eax
mov ecx, dword ptr [eax]
add edi, 014h
call dword ptr [ecx + 010h]
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [esp + 8]
lea edx, [eax + ecx*4]
lea ecx, [esi + 030h]
lea eax, [edi + edx*2 + 4]
mov edx, 2
loc_76461e:
mov edi, dword ptr [ecx - 8]
add eax, 010h
test edi, edi
je short loc_764630
mov edi, dword ptr [esi + 054h]
imul edi, dword ptr [ecx]
add eax, edi
loc_764630:
add ecx, 010h
dec edx
jne short loc_76461e
pop edi
pop esi
add esp, 0A4h
ret
loc_76463f:
mov eax, edi
pop edi
pop esi
add esp, 0A4h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
