.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aOnlyRenderingS:byte
public _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
public loc_7f2aee
public loc_7f2b01
public loc_7f2b24
public loc_7f2b2a
public loc_7f2b37
public loc_7f2b40
public loc_7f2b44
public loc_7f2b65
public loc_7f2b70
.text segment byte public use32 'CODE'
_Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:
sub esp, 8
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
mov edi, dword ptr [esp + 02Ch]
push edi
push eax
push ebx
push ebp
call dword ptr [ecx + 4]
mov esi, eax
add esp, 010h
test esi, esi
db 0Fh,085h,086h,00h,00h,00h ; jne 0x7f2b65
lea eax, [ebp - 0Dh]
cmp eax, 5
db 077h,05Dh ; ja 0x7f2b44
db 0FFh,024h,085h,070h,02Bh,07Fh,00h ; jmp dword ptr [eax*4 + 0x7f2b70]
loc_7f2aee:
pop edi
pop esi
mov dword ptr [ebx], 1
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7f2b01:
xor edx, edx
test edi, edi
sete dl
mov esi, edx
test esi, esi
je short loc_7f2b44
mov eax, dword ptr ds:[_RwEngineInstance]
push offset aOnlyRenderingS
push ebx
call dword ptr [eax + 0F8h]
add esp, 8
jmp short loc_7f2b40
loc_7f2b24:
mov dword ptr [ebx], 0
loc_7f2b2a:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7f2b37:
xor ecx, ecx
test edi, edi
sete cl
mov esi, ecx
loc_7f2b40:
test esi, esi
jne short loc_7f2b65
loc_7f2b44:
push ebp
push 018h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
loc_7f2b65:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h
loc_7f2b70:
dd offset loc_7f2aee
db 01h,02Bh,07Fh,00h,024h,02Bh,07Fh,00h,037h,02Bh,07Fh,00h,02Ah,02Bh,07Fh,00h
db 02Ah,02Bh,07Fh,00h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
