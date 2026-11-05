.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern sub_4e4e80:near
public _ZN27CAEPedlessSpeechAudioEntity9TerminateEv
public loc_4e6374
.text segment byte public use32 'CODE'
_ZN27CAEPedlessSpeechAudioEntity9TerminateEv:
push ebx
push esi
mov esi, ecx
call near ptr sub_4e4e80
mov ecx, dword ptr [esi + 0114h]
xor ebx, ebx
or eax, 0FFFFFFFFh
mov dword ptr [esi + 4], ebx
mov byte ptr [esi + 090h], bl
mov word ptr [esi + 092h], ax
mov word ptr [esi + 094h], ax
mov byte ptr [esi + 098h], bl
mov byte ptr [esi + 099h], bl
mov byte ptr [esi + 09Ah], bl
mov dword ptr [esi + 0A0h], ebx
mov word ptr [esi + 0A4h], ax
mov word ptr [esi + 0A6h], ax
mov word ptr [esi + 0A8h], ax
mov dword ptr [esi + 0ACh], 0C2C80000h
add esi, 0114h
cmp ecx, ebx
je short loc_4e6374
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], ebx
loc_4e6374:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
