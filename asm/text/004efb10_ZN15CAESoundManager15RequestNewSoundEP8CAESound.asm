.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware30RequestVirtualChannelSoundInfoEttt:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CAESound12NewVPSLentryEv:near
extern _ZN8CAESoundaSERS_:near
public _ZN15CAESoundManager15RequestNewSoundEP8CAESound
public loc_4efb14
public loc_4efb2a
public loc_4efb31
public loc_4efb61
.text segment byte public use32 'CODE'
_ZN15CAESoundManager15RequestNewSoundEP8CAESound:
push esi
push edi
xor esi, esi
loc_4efb14:
movsx eax, si
imul eax, eax, 074h
cmp word ptr [ecx + eax*1 + 05Ch], 0
je short loc_4efb31
inc esi
cmp si, 012Ch
jl short loc_4efb14
loc_4efb2a:
pop edi
xor eax, eax
pop esi
ret 4
loc_4efb31:
movsx edx, si
imul edx, edx, 074h
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
lea ebp, [edx + ecx*1]
lea edi, [ebp + 4]
push ebx
mov ecx, edi
call near ptr _ZN8CAESoundaSERS_
mov ecx, dword ptr [ebx + 8]
add ebx, 8
test ecx, ecx
je short loc_4efb61
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [ebx], 0
loc_4efb61:
mov ecx, edi
call near ptr _ZN8CAESound12NewVPSLentryEv
xor eax, eax
mov ax, word ptr [edi]
xor ecx, ecx
mov cx, word ptr [ebp + 6]
push eax
push ecx
push esi
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware30RequestVirtualChannelSoundInfoEttt
cmp si, 012Ch
pop ebp
pop ebx
jge short loc_4efb2a
mov eax, edi
pop edi
pop esi
ret 4
.text ends
end
