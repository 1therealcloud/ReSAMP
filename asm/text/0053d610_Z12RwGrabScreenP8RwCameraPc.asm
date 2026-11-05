.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RsGrabScreenP8RwCamera:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z15RtBMPImageWriteP7RwImagePKc:near
public _Z12RwGrabScreenP8RwCameraPc
public loc_53d640
public loc_53d65e
public loc_53d672
.text segment byte public use32 'CODE'
_Z12RwGrabScreenP8RwCameraPc:
mov eax, dword ptr [esp + 4]
sub esp, 0100h
push esi
push edi
push eax
call near ptr _Z12RsGrabScreenP8RwCamera
mov esi, eax
add esp, 4
test esi, esi
mov edi, 1
je short loc_53d672
mov eax, dword ptr [esp + 0110h]
lea edx, [esp + 8]
sub edx, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_53d640:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_53d640
lea ecx, [esp + 8]
push ecx
push esi
call near ptr _Z15RtBMPImageWriteP7RwImagePKc
add esp, 8
test eax, eax
jne short loc_53d65e
xor edi, edi
loc_53d65e:
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 4
mov eax, edi
pop edi
pop esi
add esp, 0100h
ret
loc_53d672:
pop edi
xor eax, eax
pop esi
add esp, 0100h
ret
db 090h,090h,090h
.text ends
end
