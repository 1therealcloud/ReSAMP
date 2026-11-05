.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
public _ZN15CClothesBuilder26PlaceTextureOnTopOfTextureEP9RwTextureS1_
public loc_5a57e5
public loc_5a57f1
public loc_5a5803
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder26PlaceTextureOnTopOfTextureEP9RwTextureS1_:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [ecx]
push esi
mov esi, dword ptr [eax]
push edi
push 3
push 0
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
push 3
push 0
push ebx
mov edi, eax
call near ptr _Z12RwRasterLockP8RwRasterhi
mov edx, dword ptr [esi + 0Ch]
imul edx, dword ptr [esi + 010h]
add esp, 018h
xor ecx, ecx
test edx, edx
jle short loc_5a5803
loc_5a57e5:
mov edx, dword ptr [edi]
test edx, 0FF000000h
je short loc_5a57f1
mov dword ptr [eax], edx
loc_5a57f1:
mov edx, dword ptr [esi + 0Ch]
imul edx, dword ptr [esi + 010h]
add edi, 4
add eax, 4
inc ecx
cmp ecx, edx
jl short loc_5a57e5
loc_5a5803:
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
push ebx
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 8
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
