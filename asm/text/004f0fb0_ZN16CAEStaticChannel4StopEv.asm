.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
extern g_numSoundChannelsUsed:byte
public _ZN16CAEStaticChannel4StopEv
public loc_4f0fe4
public loc_4f0fef
public loc_4f0ffc
public loc_4f100c
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannel4StopEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
xor ebx, ebx
cmp eax, ebx
je short loc_4f0fe4
test byte ptr [esi + 05Ch], 1
je short loc_4f0fe4
push 1
push -1
push 0C2C80000h
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f0fe4
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
loc_4f0fe4:
cmp dword ptr [esi + 8], ebx
je short loc_4f0fef
dec dword ptr ds:[g_numSoundChannelsUsed]
loc_4f0fef:
mov eax, dword ptr [esi + 8]
cmp eax, ebx
je short loc_4f0ffc
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4f0ffc:
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebx
mov dword ptr [esi + 8], ebx
je short loc_4f100c
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4f100c:
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 038h], bl
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
