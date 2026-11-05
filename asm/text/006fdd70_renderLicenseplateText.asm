.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _rasterPlatecharset:byte
extern sub_6fd7c0:near
public _renderLicenseplateText
public loc_6fddad
public loc_6fddb4
public loc_6fddc0
public loc_6fde05
public loc_6fde07
.text segment byte public use32 'CODE'
_renderLicenseplateText:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 024h]
push 5
push 0
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 0Ch
test eax, eax
je short loc_6fddad
mov ecx, dword ptr ds:[_rasterPlatecharset]
test ecx, ecx
je short loc_6fddad
mov ecx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ecx + 018h]
test ecx, ecx
mov dword ptr [esp + 0Ch], ecx
je short loc_6fddad
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
mov dword ptr [esp + 010h], ecx
jne short loc_6fddb4
loc_6fddad:
xor al, al
pop esi
add esp, 010h
ret
loc_6fddb4:
push ebx
push ebp
push edi
xor ebp, ebp
mov ebx, eax
jmp short loc_6fddc0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6fddc0:
mov ecx, dword ptr [esp + 024h]
mov eax, 1
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], eax
lea edx, [esp + 010h]
lea eax, [esp + 014h]
push edx
push eax
mov al, byte ptr [ecx + ebp*1]
call near ptr sub_6fd7c0
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr ds:[_rasterPlatecharset]
shl eax, 6
add eax, esi
shl eax, 5
add esp, 8
add eax, ecx
mov esi, ebx
mov edi, 010h
loc_6fde05:
xor ecx, ecx
loc_6fde07:
mov dl, byte ptr [ecx + eax*1]
mov byte ptr [ecx + esi*1], dl
inc ecx
cmp ecx, 020h
jl short loc_6fde07
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
add eax, ecx
add esi, edx
dec edi
jne short loc_6fde05
inc ebp
add ebx, 020h
cmp ebp, 8
jl short loc_6fddc0
mov eax, dword ptr [esp + 030h]
push eax
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
pop edi
pop ebp
pop ebx
mov al, 1
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
