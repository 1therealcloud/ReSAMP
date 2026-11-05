.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwImageResample:near
extern _Z13RwImageCreateiii:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z17RwImageFreePixelsP7RwImage:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern rwImageCopy?3:near
public _RwImageCreateResample
public loc_80cd4d
public loc_80cd9f
public loc_80cdd5
public loc_80cde3
public loc_80cde9
public loc_80cdf7
public loc_80ce06
.text segment byte public use32 'CODE'
_RwImageCreateResample:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push ebx
push esi
push edi
push 020h
push eax
push ecx
call near ptr _Z13RwImageCreateiii
mov edi, eax
add esp, 0Ch
test edi, edi
je near ptr loc_80ce06
push edi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_80cd4d
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebx
ret
loc_80cd4d:
mov ebx, dword ptr [esp + 010h]
cmp dword ptr [ebx + 0Ch], 020h
je near ptr loc_80cde9
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [ebx + 4]
push 020h
push edx
push eax
call near ptr _Z13RwImageCreateiii
mov esi, eax
add esp, 0Ch
test esi, esi
je near ptr loc_80cdf7
push esi
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_80cd9f
push esi
call near ptr _Z14RwImageDestroyP7RwImage
push edi
call near ptr _Z17RwImageFreePixelsP7RwImage
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebx
ret
loc_80cd9f:
push ebx
push esi
call near ptr rwImageCopy?3
push esi
push edi
call near ptr _RwImageResample
add esp, 010h
test eax, eax
push esi
jne short loc_80cdd5
call near ptr _Z17RwImageFreePixelsP7RwImage
push esi
call near ptr _Z14RwImageDestroyP7RwImage
push edi
call near ptr _Z17RwImageFreePixelsP7RwImage
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebx
ret
loc_80cdd5:
call near ptr _Z17RwImageFreePixelsP7RwImage
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 8
loc_80cde3:
mov eax, edi
pop edi
pop esi
pop ebx
ret
loc_80cde9:
push ebx
push edi
call near ptr _RwImageResample
add esp, 8
test eax, eax
jne short loc_80cde3
loc_80cdf7:
push edi
call near ptr _Z17RwImageFreePixelsP7RwImage
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 8
loc_80ce06:
pop edi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
