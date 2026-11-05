.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern sub_4d88d0:near
extern sub_4d8f00:near
public CAudioManager__isWavLoaded
public loc_4ebfb2
public loc_4ebfce
.text segment byte public use32 'CODE'
CAudioManager__isWavLoaded:
mov dl, byte ptr [esp + 4]
cmp dl, 4
mov al, 1
jae short loc_4ebfce
push esi
movzx esi, dl
shl esi, 5
add ecx, esi
mov esi, dword ptr [ecx + 0A8h]
test esi, esi
pop esi
jl short loc_4ebfce
mov eax, dword ptr [ecx + 0ACh]
test eax, eax
jl short loc_4ebfb2
movzx ax, dl
xor edx, edx
mov dx, word ptr [ecx + 0ACh]
add eax, 01Ah
push eax
xor eax, eax
mov ax, word ptr [ecx + 0A8h]
push edx
mov ecx, offset AEAudioHardware
push eax
call near ptr sub_4d8f00
ret 4
loc_4ebfb2:
movzx dx, dl
xor eax, eax
mov ax, word ptr [ecx + 0A8h]
mov ecx, offset AEAudioHardware
add edx, 01Ah
push edx
push eax
call near ptr sub_4d88d0
loc_4ebfce:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
