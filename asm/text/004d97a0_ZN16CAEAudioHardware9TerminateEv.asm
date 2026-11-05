.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZdlPv:near
extern dummy_4EEA30:near
extern dummy_4EEA40:near
extern dummy_4F1220:near
extern sub_4dfb20:near
extern sub_4e0940:near
extern sub_4f1590:near
public _ZN16CAEAudioHardware9TerminateEv
public loc_4d97e0
public loc_4d97ee
public loc_4d9814
public loc_4d9834
public loc_4d9844
public loc_4d985a
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware9TerminateEv:
push ebx
push ebp
push esi
mov esi, ecx
push edi
lea edi, [esi + 0E14h]
xor ebx, ebx
mov ecx, edi
mov byte ptr [esi], bl
call near ptr sub_4f1590
mov ecx, offset AESmoothFadeThread
call near ptr dummy_4EEA30
mov ecx, edi
call near ptr dummy_4F1220
mov ecx, offset AESmoothFadeThread
call near ptr dummy_4EEA40
lea edi, [esi + 0E64h]
mov ebp, 040h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d97e0:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_4d97ee
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [edi], ebx
loc_4d97ee:
add edi, 4
dec ebp
jne short loc_4d97e0
mov edi, dword ptr [esi + 0D98h]
cmp edi, ebx
je short loc_4d9814
mov ecx, edi
call near ptr sub_4dfb20
push edi
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 0D98h], ebx
loc_4d9814:
mov edi, dword ptr [esi + 0D9Ch]
cmp edi, ebx
je short loc_4d9834
mov ecx, edi
call near ptr sub_4e0940
push edi
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 0D9Ch], ebx
loc_4d9834:
mov eax, dword ptr [esi + 0E0Ch]
cmp eax, ebx
je short loc_4d9844
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d9844:
mov eax, dword ptr [esi + 0DA0h]
cmp eax, ebx
mov dword ptr [esi + 0E0Ch], ebx
je short loc_4d985a
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4d985a:
pop edi
mov dword ptr [esi + 0DA0h], ebx
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
