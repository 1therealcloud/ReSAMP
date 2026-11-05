.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetCaps:near
extern _RwD3D9GetCurrentD3DDevice:near
public _CGamma__init
public loc_7471d2
public loc_7471e2
public loc_7471ea
public loc_7471f0
.text segment byte public use32 'CODE'
_CGamma__init:
sub esp, 0130h
push esi
mov esi, ecx
push edi
mov dword ptr [esi], 1
mov dword ptr [esi + 4], 03F000000h
mov dword ptr [esi + 8], 0C47A0000h
mov dword ptr [esi + 0Ch], 0447A0000h
call near ptr _RwD3D9GetCurrentD3DDevice
mov ecx, dword ptr [eax]
lea edx, [esp + 8]
push edx
push eax
xor edi, edi
call dword ptr [ecx + 01Ch]
call near ptr _RwD3D9GetCaps
mov ecx, dword ptr [eax + 0ECh]
test cl, cl
jns short loc_7471d2
and ecx, 0FFFFFF7Fh
mov dword ptr [eax + 0ECh], ecx
loc_7471d2:
mov eax, dword ptr [esp + 014h]
test eax, 020000h
je short loc_7471e2
mov edi, 1
loc_7471e2:
test eax, 0100000h
je short loc_7471ea
inc edi
loc_7471ea:
test edi, edi
jne short loc_7471f0
mov dword ptr [esi], edi
loc_7471f0:
pop edi
pop esi
add esp, 0130h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
